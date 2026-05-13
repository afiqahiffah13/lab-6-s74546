/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;

import java.io.Serializable;
import java.util.regex.Pattern;

public class Book implements Serializable {

    private String stuno;
    private String stuname;
    private String stuprogram;

    public Book() {
    }

    public String getStuno() {
        return stuno;
    }

    public void setStuno(String stuno) {
        // Regular Expression: 2 Huruf Besar diikuti nombor
        String regex = "^[A-Z]{2}\\d+$";
        if (stuno != null && Pattern.matches(regex, stuno)) {
            this.stuno = stuno;
        } else {
            this.stuno = "INVALID";
        }
    }

    public String getStuname() {
        return stuname;
    }

    public void setStuname(String stuname) {
        this.stuname = stuname;
    }

    public String getStuprogram() {
        return stuprogram;
    }

    public void setStuprogram(String stuprogram) {
        this.stuprogram = stuprogram;
    }
}
