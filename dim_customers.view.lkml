
# LookML view for dim_customers
# This would be used in Looker for dashboards

view: dim_customers {
  sql_table_name: analytics.dim_customers ;;
  
  dimension: customer_id {
    type: number
    primary_key: yes
    sql: ${TABLE}.customer_id ;;
  }
  
  dimension: country {
    type: string
    sql: ${TABLE}.country ;;
  }
  
  dimension: customer_segment {
    type: string
    sql: ${TABLE}.customer_segment ;;
  }
  
  dimension: customer_value_tier {
    type: string
    sql: ${TABLE}.customer_value_tier ;;
  }
  
  dimension: total_spent {
    type: number
    value_format: "£#,##0.00"
    sql: ${TABLE}.total_spent ;;
  }
  
  measure: customer_count {
    type: count
    drill_fields: [customer_id, country, customer_value_tier]
  }
  
  measure: total_revenue {
    type: sum
    sql: ${total_spent} ;;
    value_format: "£#,##0.00"
  }
}
