package com.example.baitap2;

import com.example.baitap2.entity.Course;
import com.example.baitap2.repository.CourseRepository;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.HashMap;
import java.util.Map;

@Controller
public class CourseController {
    @Autowired
    private CourseRepository courseRepository;

    @GetMapping("/home")
    public String list(Model model) {
        model.addAttribute("listKH", courseRepository.findAll());
        return "home";
    }

    @GetMapping("reset")
    public String reset(Model model, @ModelAttribute("kh") Course course) {
        model.addAttribute("listKH", courseRepository.findAll());
        course.setMaKhoaHoc("");
        course.setBiDanhKhoaHoc("");
        course.setTenKhoaHoc("");
        model.addAttribute("kh", course);

        return "home";
    }

    @PostMapping("create")
    public String create(Model model, @ModelAttribute("kh") @Valid Course course, BindingResult result) {
        try{
            model.addAttribute("kh", course);
            model.addAttribute("listKH", courseRepository.findAll());
            course.setTrangThai(true);
            Map<String, String> errorMessage = new HashMap<>();
            for (FieldError e : result.getFieldErrors()) {
                errorMessage.put(e.getField(), e.getDefaultMessage());
            }
            if (result.hasErrors()) {
                model.addAttribute("error", errorMessage);
                System.out.println(result.getErrorCount());
                return "home";
            }
            if(courseRepository.findByMaKhoaHoc(course.getMaKhoaHoc())!=null){
                model.addAttribute("errorMa","Ma trung");
                return "home";
            }
            model.addAttribute("alertSave", "Them thanh cong");
            courseRepository.save(course);
        }catch(Exception e){
            model.addAttribute("alertSave","Them that bai\nError:"+e.getMessage());
        }
        return "home";
    }

    @GetMapping("/detail/{id}")
    public String detail(Model model, @PathVariable("id") Integer id) {
        model.addAttribute("kh", courseRepository.findById(id).get());
        return "detail";
    }

    @GetMapping("delete/{id}")
    public String delete(Model model, @PathVariable("id") Integer id) {
        model.addAttribute("listKH", courseRepository.findAll());
        try{
            courseRepository.deleteById(id);
            model.addAttribute("alertDelete", "Xoa thanh cong");
            return "home";
        }catch(Exception e){
            model.addAttribute("alertDelete","Xoa that bai\nError:"+e.getMessage());
            return "detail/"+id;
        }

    }
}
