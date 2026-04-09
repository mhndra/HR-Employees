{% docs employees %}
Hasil loading data karyawan langsung menggunakan COPY INTO <table> query.
{% enddocs %}

{% docs education_levels %}
Hasil loading data jenjang pendidikan terakhir karyawan menggunakan COPY INTO <table> query.
{% enddocs %}

{% docs performance_ratings %}
Hasil loading data penilaian performa karyawan menggunakan COPY INTO <table> query.
{% enddocs %}

{% docs rating_levels %}
Hasil loading data tingkat penilaian performa karyawan menggunakan COPY INTO <table> query.
{% enddocs %}

{% docs satisfaction_levels %}
Hasil loading data tingkat penilaian kepuasan karyawan menggunakan COPY INTO <table> query.
{% enddocs %}

{% docs stg_employees %}
Hasil triming data, casting tipe data, replacing data, dan renaming kolom pada tabel employees.
{% enddocs %}

{% docs employee_key %}
Natural key dari data karyawan.
{% enddocs %}

{% docs first_name %}
Nama depan karyawan.
{% enddocs %}

{% docs last_name %}
Nama belakang karyawan.
{% enddocs %}

{% docs gender %}
Jenis kelamin karyawan.
{% enddocs %}

{% docs age %}
Umur karyawan.
{% enddocs %}

{% docs business_travel %}
Pengkategorian frekuensi perjalanan dinas karyawan.
{% enddocs %}

{% docs department %}
Departemen karyawan bekerja.
{% enddocs %}

{% docs distance_from_home_km_by_employee %}
Jarak rumah setiap karyawan ke tempat kerja dalam satuan kilometer.
{% enddocs %}

{% docs state %}
Negara bagian karyawan.
{% enddocs %}

{% docs ethnicity %}
Suku karyawan.
{% enddocs %}

{% docs education_level_id %}
Natural key dari jenjang pendidikan terakhir karyawan.
{% enddocs %}

{% docs education_field %}
Jurusan pendidikan terakhir karyawan.
{% enddocs %}

{% docs job_role %}
Posisi pekerjaan karyawan.
{% enddocs %}

{% docs marital_status %}
Status pernikahan karyawan.
{% enddocs %}

{% docs salary_by_employee %}
Gaji terakhir setiap karyawan.
{% enddocs %}

{% docs stock_option_level %}
Pengkategorian tingkat opsi saham yang dimiliki karyawan.
{% enddocs %}

{% docs is_overtime %}
Karyawan lembur atau tidak.
{% enddocs %}

{% docs hire_date %}
Tanggal karyawan direkrut oleh perusahaan.
{% enddocs %}

{% docs is_attrition %}
Karyawan keluar atau tidak.
{% enddocs %}

{% docs years_at_company_by_employee %}
Lama setiap karyawan bekerja di perusahaan dalam satuan tahun.
{% enddocs %}

{% docs years_in_most_recent_role_by_employee %}
Lama setiap karyawan bekerja pada posisi pekerjaan terakhir dalam satuan tahun.
{% enddocs %}

{% docs years_since_last_promotion_by_employee %}
Lama setiap karyawan bekerja sejak promosi terakhir dalam satuan tahun.
{% enddocs %}

{% docs years_with_current_manager_by_employee %}
Lama setiap karyawan bekerja dengan manajer terakhir dalam satuan tahun.
{% enddocs %}

{% docs stg_education_levels %}
Hasil triming data, casting tipe data, dan renaming kolom pada tabel education_levels.
{% enddocs %}

{% docs education_level_name %}
Nama jenjang pendidikan terakhir karyawan.
{% enddocs %}

{% docs stg_performance_ratings %}
Hasil casting tipe data dan renaming kolom pada tabel performance_ratings.
{% enddocs %}

{% docs performance_key %}
Natural key dari data penilaian karyawan.
{% enddocs %}

{% docs review_date %}
Tanggal penilaian karyawan ditinjau kembali.
{% enddocs %}

{% docs environment_satisfaction_level %}
Penilaian karyawan terhadap kepuasan lingkungan kerja.
{% enddocs %}

{% docs job_satisfaction_level %}
Penilaian karyawan terhadap kepuasan posisi pekerjaaan.
{% enddocs %}

{% docs relationship_satisfaction_level %}
Penilaian karyawan terhadap kepuasan hubungan kerja.
{% enddocs %}

{% docs training_opportunities_within_year %}
Banyaknya kesempatan pelatihan yang diperoleh karyawan dalam setahun.
{% enddocs %}

{% docs training_opportunities_taken %}
Banyaknya kesempatan pelatihan yang diambil oleh karyawan dalam setahun.
{% enddocs %}

{% docs work_life_balance_satisfaction_level %}
Penilaian karyawan terhadap kepuasan keseimbangan pekerjaan dengan kehidupan pribadi.
{% enddocs %}

{% docs self_rating_level %}
Penilaian performa karyawan dari diri sendiri.
{% enddocs %}

{% docs manager_rating_level %}
Penilaian performa karyawan dari manajernya.
{% enddocs %}

{% docs stg_rating_levels %}
Hasil triming data, casting tipe data, dan renaming kolom pada tabel rating_levels.
{% enddocs %}

{% docs rating_level_key %}
Natural key dari data tingkat penilaian performa karyawan.
{% enddocs %}

{% docs rating_level_name %}
Nama pengkategorian tingkat penilaian performa karyawan.
{% enddocs %}

{% docs stg_satisfaction_levels %}
Hasil casting tipe data dan renaming kolom pada tabel satisfaction_levels.
{% enddocs %}

{% docs satisfaction_level_key %}
Natural key dari data tingkat penilaian kepuasan karyawan.
{% enddocs %}

{% docs satisfaction_level_name %}
Nama pengkategorian tingkat penilaian kepuasan karyawan.
{% enddocs %}

{% docs int_employees_enriched %}
Hasil enriching data terkait nama jenjang pendidikan terakhir karyawan dalam tabel int_employees_enriched.
{% enddocs %}

{% docs dim_employees %}
Hasil mengkategorikan data karyawan.
{% enddocs %}

{% docs dim_rating_levels %}
Hasil mengkategorikan data tingkat penilaian performa karyawan.
{% enddocs %}

{% docs dim_satisfaction_levels %}
Hasil mengkategorikan data tingkat penilaian kepuasan karyawan.
{% enddocs %}

{% docs fct_employee_ratings %}
Hasil merinci data penilaian performa karyawan.
{% enddocs %}

{% docs fct_employee_satisfactions %}
Hasil merinci data penilaian kepuasan karyawan.
{% enddocs %}

{% docs dbt_scd_id %}
Surrogate key untuk SCD Type 2 tabel dim_employees.
{% enddocs %}

{% docs dbt_updated_at %}
Timestamp pembaruan snapshot data, berformat timezone UTC.
{% enddocs %}

{% docs dbt_valid_from %}
Timestamp mulai snapshot data, berformat timezone UTC. 
{% enddocs %}

{% docs dbt_valid_to %}
Timestamp kadaluwarsa snapshot data, berformat timezone UTC. 
{% enddocs %}