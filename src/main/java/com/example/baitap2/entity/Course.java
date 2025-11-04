package com.example.baitap2.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name="khoa_hoc")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class Course {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name="id")
    private Integer id;

    @Column(name="ma_khoa_hoc")
    @NotBlank(message = "Ma khoa hoc khong duoc trong")
    private String maKhoaHoc;

    @Column(name="ten_khoa_hoc")
    @NotBlank(message = "Ten khoa hoc khong duoc trong")
    private String tenKhoaHoc;

    @Column(name = "bi_danh_khoa_hoc")
    @NotBlank(message = "Bi danh khoa hoc khong duoc trong")
    private String biDanhKhoaHoc;

    @Column(name="trang_thai")
    private Boolean trangThai;
}
