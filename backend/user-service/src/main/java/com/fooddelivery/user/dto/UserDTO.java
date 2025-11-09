package com.fooddelivery.user.dto;

import com.fooddelivery.common.enums.UserRole;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserDTO {
    private Long id;
    private String email;
    private String phoneNumber;
    private String firstName;
    private String lastName;
    private String profileImageUrl;
    private UserRole role;
    private Boolean emailVerified;
    private Boolean phoneVerified;
    private Boolean isActive;
    private String referralCode;
    private List<AddressDTO> addresses;
}
