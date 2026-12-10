package models

import (
	"errors"
	"fmt"
	"reflect"
	"strings"
	"time"

	"github.com/beego/beego/v2/client/orm"
)

// VersionPolitica: cada version publicada de la politica de tratamiento de datos.
// Solo una tiene Vigente = true: es la que el usuario debe haber aceptado.
// (tabla auth.version_politica, ver sql/17_versiones_politica.sql)
type VersionPolitica struct {
	Id                int       `orm:"column(id_version_politica);pk;auto"`
	Version           string    `orm:"column(version)"`
	FechaVigencia     time.Time `orm:"column(fecha_vigencia);type(date)"`
	Resumen           string    `orm:"column(resumen);null"`
	Vigente           bool      `orm:"column(vigente)"`
	Activo            bool      `orm:"column(activo)"`
	FechaCreacion     time.Time `orm:"column(fecha_creacion);type(timestamp without time zone);auto_now_add"`
	FechaModificacion time.Time `orm:"column(fecha_modificacion);type(timestamp without time zone);auto_now"`
}

func (t *VersionPolitica) TableName() string {
	return "version_politica"
}

func init() {
	orm.RegisterModel(new(VersionPolitica))
}

// AddVersionPolitica insert a new VersionPolitica into database and returns
// last inserted Id on success.
func AddVersionPolitica(m *VersionPolitica) (id int64, err error) {
	o := orm.NewOrm()
	id, err = o.Insert(m)
	return
}

// GetVersionPoliticaById retrieves VersionPolitica by Id. Returns error if
// Id doesn't exist
func GetVersionPoliticaById(id int) (v *VersionPolitica, err error) {
	o := orm.NewOrm()
	v = &VersionPolitica{Id: id}
	if err = o.Read(v); err == nil {
		return v, nil
	}
	return nil, err
}

// GetAllVersionPolitica retrieves all VersionPolitica matches certain condition. Returns empty list if
// no records exist
func GetAllVersionPolitica(query map[string]string, fields []string, sortby []string, order []string,
	offset int64, limit int64) (ml []interface{}, err error) {
	o := orm.NewOrm()
	qs := o.QueryTable(new(VersionPolitica))
	// query k=v
	for k, v := range query {
		// rewrite dot-notation to Object__Attribute
		k = strings.Replace(k, ".", "__", -1)
		if strings.Contains(k, "isnull") {
			qs = qs.Filter(k, (v == "true" || v == "1"))
		} else {
			qs = qs.Filter(k, v)
		}
	}
	// order by:
	var sortFields []string
	if len(sortby) != 0 {
		if len(sortby) == len(order) {
			// 1) for each sort field, there is an associated order
			for i, v := range sortby {
				orderby := ""
				if order[i] == "desc" {
					orderby = "-" + v
				} else if order[i] == "asc" {
					orderby = v
				} else {
					return nil, errors.New("Error: Invalid order. Must be either [asc|desc]")
				}
				sortFields = append(sortFields, orderby)
			}
			qs = qs.OrderBy(sortFields...)
		} else if len(sortby) != len(order) && len(order) == 1 {
			// 2) there is exactly one order, all the sorted fields will be sorted by this order
			for _, v := range sortby {
				orderby := ""
				if order[0] == "desc" {
					orderby = "-" + v
				} else if order[0] == "asc" {
					orderby = v
				} else {
					return nil, errors.New("Error: Invalid order. Must be either [asc|desc]")
				}
				sortFields = append(sortFields, orderby)
			}
		} else if len(sortby) != len(order) && len(order) != 1 {
			return nil, errors.New("Error: 'sortby', 'order' sizes mismatch or 'order' size is not 1")
		}
	} else {
		if len(order) != 0 {
			return nil, errors.New("Error: unused 'order' fields")
		}
	}

	var l []VersionPolitica
	qs = qs.OrderBy(sortFields...)
	if _, err = qs.Limit(limit, offset).All(&l, fields...); err == nil {
		if len(fields) == 0 {
			for _, v := range l {
				ml = append(ml, v)
			}
		} else {
			// trim unused fields
			for _, v := range l {
				m := make(map[string]interface{})
				val := reflect.ValueOf(v)
				for _, fname := range fields {
					m[fname] = val.FieldByName(fname).Interface()
				}
				ml = append(ml, m)
			}
		}
		return ml, nil
	}
	return nil, err
}

// UpdateVersionPolitica updates VersionPolitica by Id and returns error if
// the record to be updated doesn't exist
func UpdateVersionPoliticaById(m *VersionPolitica) (err error) {
	o := orm.NewOrm()
	v := VersionPolitica{Id: m.Id}
	// ascertain id exists in the database
	if err = o.Read(&v); err == nil {
		ConservarFechas(m, &v)
		var num int64
		if num, err = o.Update(m); err == nil {
			fmt.Println("Number of records updated in database:", num)
		}
	}
	return
}

// DeleteVersionPolitica deletes VersionPolitica by Id and returns error if
// the record to be deleted doesn't exist
func DeleteVersionPolitica(id int) (err error) {
	o := orm.NewOrm()
	v := VersionPolitica{Id: id}
	// ascertain id exists in the database
	if err = o.Read(&v); err == nil {
		var num int64
		if num, err = o.Delete(&VersionPolitica{Id: id}); err == nil {
			fmt.Println("Number of records deleted in database:", num)
		}
	}
	return
}
