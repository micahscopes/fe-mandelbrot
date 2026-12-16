struct layout_0_ {
    field_0_: array<u32, 4>,
}

struct layout_5_ {
    field_0_: layout_0_,
}

struct layout_6_ {
    field_0_: layout_5_,
}

struct layout_10_ {
    tag: u32,
    variant_1_0_: layout_5_,
}

const const_region_2_: array<u32, 4> = array<u32, 4>(0u, 0u, 0u, 0u);
const const_region_6_: layout_0_ = layout_0_(array<u32, 4>(0u, 0u, 0u, 0u));

@group(0) @binding(0) 
var<storage> checked_inputs: array<u32>;
@group(0) @binding(1) 
var<storage, read_write> checked_outputs: array<u32>;
@group(0) @binding(2) 
var<storage, read_write> checked_status: array<u32>;
@group(0) @binding(3) 
var<storage> checked_params: array<u32, 13>;

fn grid_component_body(param: u32, param_1: u32, param_2: u32, param_3: u32, fault_status_1: ptr<function, u32>) -> layout_6_ {
    var local: array<u32, 4>;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;

    let _e12 = (param * 2u);
    if (param > 2147483647u) {
    } else {
        let _e15 = (_e12 + 1u);
        if (_e15 < _e12) {
        } else {
            let _e17 = (_e15 < param_1);
            let _e20 = select((_e15 - param_1), (param_1 - _e15), _e17);
            let _e24 = ((param_2 & 8388607u) | 8388608u);
            let _e26 = (_e20 & 65535u);
            let _e28 = (_e20 >> 16u);
            let _e29 = (_e24 & 65535u);
            let _e30 = (_e24 >> 16u);
            let _e31 = (_e26 * _e29);
            let _e32 = (_e26 * _e30);
            let _e33 = (_e28 * _e29);
            let _e39 = (((_e31 >> 16u) + (_e32 & 65535u)) + (_e33 & 65535u));
            let _e42 = ((_e31 & 65535u) | (_e39 << 16u));
            let _e48 = ((((_e28 * _e30) + (_e32 >> 16u)) + (_e33 >> 16u)) + (_e39 >> 16u));
            let _e50 = (param_3 >> 5u);
            let _e52 = (param_3 & 31u);
            local = const_region_2_;
            if (_e50 < 4u) {
                local[_e50] = select(0u, (_e42 << (_e52 & 31u)), (_e52 < 32u));
                let _e71 = (_e50 + 1u);
                if (_e71 < 4u) {
                    local[_e71] = select(0u, (_e48 << (_e52 & 31u)), (_e52 < 32u));
                    if (_e52 == 0u) {
                        local_4 = 9u;
                    } else {
                        let _e77 = local[_e71];
                        let _e80 = ((32u - _e52) & 31u);
                        local[_e71] = (_e77 | select(0u, (_e42 >> (_e80 & 31u)), (_e80 < 32u)));
                        let _e95 = select(0u, (_e48 >> (_e80 & 31u)), (_e80 < 32u));
                        if (_e95 == 0u) {
                            local_4 = 9u;
                        } else {
                            let _e99 = (_e50 + 2u);
                            if (_e99 < 4u) {
                                local[_e99] = _e95;
                                local_4 = 9u;
                            } else {
                                local_4 = 7u;
                            }
                        }
                    }
                    let _e105 = local_4;
                    if (_e105 == 9u) {
                        let _e110 = local[3];
                        let _e111 = (_e110 >> 16u);
                        if (param_1 == 0u) {
                            let _e112 = (*fault_status_1);
                            if (_e112 == 0u) {
                                (*fault_status_1) = 18u;
                            }
                            return layout_6_();
                        } else {
                            if (param_1 == 0u) {
                                let _e119 = (*fault_status_1);
                                if (_e119 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e127 = (((_e111 % param_1) << 16u) | (_e110 & 65535u));
                            if (param_1 == 0u) {
                                let _e130 = (*fault_status_1);
                                if (_e130 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            if (param_1 == 0u) {
                                let _e139 = (*fault_status_1);
                                if (_e139 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            local[3] = (((_e111 / param_1) << 16u) | (_e127 / param_1));
                            if (param_1 == 0u) {
                                let _e148 = (*fault_status_1);
                                if (_e148 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e156 = local[2];
                            let _e158 = (((_e127 % param_1) << 16u) | (_e156 >> 16u));
                            if (param_1 == 0u) {
                                let _e161 = (*fault_status_1);
                                if (_e161 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e169 = (((_e158 % param_1) << 16u) | (_e156 & 65535u));
                            if (param_1 == 0u) {
                                let _e172 = (*fault_status_1);
                                if (_e172 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            if (param_1 == 0u) {
                                let _e181 = (*fault_status_1);
                                if (_e181 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            local[2] = (((_e158 / param_1) << 16u) | (_e169 / param_1));
                            if (param_1 == 0u) {
                                let _e190 = (*fault_status_1);
                                if (_e190 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e198 = local[1];
                            let _e200 = (((_e169 % param_1) << 16u) | (_e198 >> 16u));
                            if (param_1 == 0u) {
                                let _e203 = (*fault_status_1);
                                if (_e203 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e211 = (((_e200 % param_1) << 16u) | (_e198 & 65535u));
                            if (param_1 == 0u) {
                                let _e214 = (*fault_status_1);
                                if (_e214 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            if (param_1 == 0u) {
                                let _e223 = (*fault_status_1);
                                if (_e223 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            local[1] = (((_e200 / param_1) << 16u) | (_e211 / param_1));
                            if (param_1 == 0u) {
                                let _e232 = (*fault_status_1);
                                if (_e232 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e240 = local[0];
                            let _e242 = (((_e211 % param_1) << 16u) | (_e240 >> 16u));
                            if (param_1 == 0u) {
                                let _e245 = (*fault_status_1);
                                if (_e245 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e253 = (((_e242 % param_1) << 16u) | (_e240 & 65535u));
                            if (param_1 == 0u) {
                                let _e256 = (*fault_status_1);
                                if (_e256 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            if (param_1 == 0u) {
                                let _e265 = (*fault_status_1);
                                if (_e265 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            local[0] = (((_e242 / param_1) << 16u) | (_e253 / param_1));
                            if (param_1 == 0u) {
                                let _e274 = (*fault_status_1);
                                if (_e274 == 0u) {
                                    (*fault_status_1) = 18u;
                                }
                                return layout_6_();
                            }
                            let _e279 = (_e253 % param_1);
                            if (_e279 > 2147483647u) {
                            } else {
                                if ((_e279 * 2u) < param_1) {
                                } else {
                                    local_1 = 1u;
                                    local_2 = 0u;
                                    loop {
                                        let _e285 = local_1;
                                        let _e286 = local_2;
                                        if (_e286 < 4u) {
                                            let _e289 = local[_e286];
                                            local[_e286] = (_e289 + _e285);
                                            let _e291 = local[_e286];
                                            local_1 = select(0u, _e285, (_e291 == 0u));
                                            local_2 = (_e286 + 1u);
                                            continue;
                                        } else {
                                            break;
                                        }
                                    }
                                }
                                let _e299 = local[0];
                                let _e301 = local[1];
                                let _e303 = local[2];
                                let _e305 = local[3];
                                let _e306 = (_e305 | select(0u, 2147483648u, _e17));
                                let _e308 = (_e306 & 2147483647u);
                                if (_e306 < 2147483648u) {
                                    local_3 = 0u;
                                } else {
                                    if (_e308 == 0u) {
                                        if (_e303 == 0u) {
                                            if (_e301 == 0u) {
                                                if (_e299 == 0u) {
                                                    local_3 = 0u;
                                                } else {
                                                    local_4 = 22u;
                                                }
                                            } else {
                                                local_4 = 22u;
                                            }
                                        } else {
                                            local_4 = 22u;
                                        }
                                    } else {
                                        local_4 = 22u;
                                    }
                                    let _e323 = local_4;
                                    if (_e323 == 22u) {
                                        local_3 = 2147483648u;
                                    }
                                }
                                let _e325 = local_3;
                                return layout_6_(layout_5_(layout_0_(array<u32, 4>(_e299, _e301, _e303, (_e308 | _e325)))));
                            }
                        }
                    }
                } else {
                    local_4 = 7u;
                }
            } else {
                local_4 = 7u;
            }
            let _e334 = local_4;
            if (_e334 == 7u) {
                let _e336 = (*fault_status_1);
                if (_e336 == 0u) {
                    (*fault_status_1) = 50u;
                }
                return layout_6_();
            }
        }
    }
    let _e341 = (*fault_status_1);
    if (_e341 == 0u) {
        (*fault_status_1) = 17u;
    }
    return layout_6_();
}

fn sub_body(param_4: ptr<function, layout_0_>, param_5: ptr<function, layout_0_>, fault_status_2: ptr<function, u32>) -> layout_0_ {
    var local_5: layout_0_;
    var local_6: layout_0_;
    var local_7: u32;
    var local_8: u32;
    var local_9: bool;
    var local_10: u32;
    var local_11: bool;
    var local_12: layout_0_;

    local_6 = const_region_6_;
    local_7 = 0u;
    local_8 = 0u;
    loop {
        let _e15 = local_6;
        let _e16 = local_7;
        let _e17 = local_8;
        let _e19 = (*param_4).field_0_[_e17];
        let _e21 = (*param_5).field_0_[_e17];
        let _e22 = (_e19 - _e21);
        if (_e19 < _e21) {
            local_9 = false;
            local_10 = 1u;
        } else {
            if (_e22 < _e16) {
                local_9 = false;
                local_10 = 1u;
            } else {
                local_9 = true;
                local_10 = 0u;
            }
        }
        let _e28 = local_9;
        local_11 = _e28;
        let _e29 = local_10;
        local_5 = _e15;
        local_5.field_0_[_e17] = (_e22 - _e16);
        let _e33 = local_5;
        local_12 = _e33;
        let _e34 = (_e17 + 1u);
        if (_e34 < 4u) {
            local_6 = _e33;
            local_7 = _e29;
            local_8 = _e34;
            continue;
        } else {
            break;
        }
    }
    let _e37 = local_11;
    if _e37 {
        let _e38 = local_12;
        return _e38;
    } else {
        let _e39 = (*fault_status_2);
        if (_e39 == 0u) {
            (*fault_status_2) = 1u;
        }
        return layout_0_();
    }
}

fn impl_Fixed_plus_g2820_body(param_6: layout_5_, param_7: layout_5_, fault_status_3: ptr<function, u32>) -> layout_10_ {
    var local_13: layout_0_;
    var local_14: layout_0_;
    var local_15: layout_0_;
    var local_16: layout_0_;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: layout_0_;
    var local_23: u32;
    var local_24: u32;

    let _e19 = (param_6.field_0_.field_0_[3] & 2147483647u);
    local_13 = layout_0_(array<u32, 4>(param_6.field_0_.field_0_[0], param_6.field_0_.field_0_[1], param_6.field_0_.field_0_[2], _e19));
    let _e28 = (param_7.field_0_.field_0_[3] & 2147483647u);
    local_14 = layout_0_(array<u32, 4>(param_7.field_0_.field_0_[0], param_7.field_0_.field_0_[1], param_7.field_0_.field_0_[2], _e28));
    let _e35 = (param_6.field_0_.field_0_[3] < 2147483648u);
    let _e37 = (param_7.field_0_.field_0_[3] < 2147483648u);
    if (!(_e35) == !(_e37)) {
        local_16 = const_region_6_;
        local_17 = 0u;
        local_18 = 0u;
        loop {
            let _e44 = local_16;
            let _e45 = local_17;
            let _e46 = local_18;
            let _e48 = local_13.field_0_[_e46];
            let _e50 = local_14.field_0_[_e46];
            let _e51 = (_e48 + _e50);
            let _e56 = (_e51 + _e45);
            local_15 = _e44;
            local_15.field_0_[_e46] = _e56;
            let _e63 = local_15;
            local_22 = _e63;
            let _e64 = (select(0u, 1u, (_e51 < _e48)) + select(0u, 1u, (_e56 < _e51)));
            local_23 = _e64;
            let _e66 = (_e46 + 1u);
            if (_e66 < 4u) {
                local_16 = _e63;
                local_17 = _e64;
                local_18 = _e66;
                continue;
            } else {
                break;
            }
        }
        let _e69 = local_23;
        if (_e69 == 0u) {
            let _e72 = local_22;
            if (_e72.field_0_[3] < 2147483648u) {
                if _e35 {
                    local_19 = 0u;
                } else {
                    if (_e72.field_0_[3] == 0u) {
                        if (_e72.field_0_[2] == 0u) {
                            if (_e72.field_0_[1] == 0u) {
                                if (_e72.field_0_[0] == 0u) {
                                    local_19 = 0u;
                                } else {
                                    local_24 = 12u;
                                }
                            } else {
                                local_24 = 12u;
                            }
                        } else {
                            local_24 = 12u;
                        }
                    } else {
                        local_24 = 12u;
                    }
                    let _e92 = local_24;
                    if (_e92 == 12u) {
                        local_19 = 2147483648u;
                    }
                }
                let _e94 = local_19;
                return layout_10_(1u, layout_5_(layout_0_(array<u32, 4>(_e72.field_0_[0], _e72.field_0_[1], _e72.field_0_[2], (_e72.field_0_[3] | _e94)))));
            } else {
                return layout_10_(0u, layout_5_());
            }
        } else {
            return layout_10_(0u, layout_5_());
        }
    } else {
        if (_e19 < _e28) {
        } else {
            if (_e19 > _e28) {
                local_24 = 31u;
            } else {
                if (param_6.field_0_.field_0_[2] < param_7.field_0_.field_0_[2]) {
                } else {
                    if (param_6.field_0_.field_0_[2] > param_7.field_0_.field_0_[2]) {
                        local_24 = 31u;
                    } else {
                        if (param_6.field_0_.field_0_[1] < param_7.field_0_.field_0_[1]) {
                        } else {
                            if (param_6.field_0_.field_0_[1] > param_7.field_0_.field_0_[1]) {
                                local_24 = 31u;
                            } else {
                                if (param_6.field_0_.field_0_[0] < param_7.field_0_.field_0_[0]) {
                                } else {
                                    local_24 = 31u;
                                }
                            }
                        }
                    }
                }
            }
            let _e119 = local_24;
            if (_e119 == 31u) {
                let _e121 = sub_body((&local_13), (&local_14), fault_status_3);
                let _e122 = (*fault_status_3);
                if (_e122 != 0u) {
                    return layout_10_();
                }
                if (_e121.field_0_[3] < 2147483648u) {
                    if _e35 {
                        local_21 = 0u;
                    } else {
                        if (_e121.field_0_[3] == 0u) {
                            if (_e121.field_0_[2] == 0u) {
                                if (_e121.field_0_[1] == 0u) {
                                    if (_e121.field_0_[0] == 0u) {
                                        local_21 = 0u;
                                    } else {
                                        local_24 = 38u;
                                    }
                                } else {
                                    local_24 = 38u;
                                }
                            } else {
                                local_24 = 38u;
                            }
                        } else {
                            local_24 = 38u;
                        }
                        let _e145 = local_24;
                        if (_e145 == 38u) {
                            local_21 = 2147483648u;
                        }
                    }
                    let _e147 = local_21;
                    return layout_10_(1u, layout_5_(layout_0_(array<u32, 4>(_e121.field_0_[0], _e121.field_0_[1], _e121.field_0_[2], (_e121.field_0_[3] | _e147)))));
                } else {
                    return layout_10_(0u, layout_5_());
                }
            }
        }
        let _e157 = sub_body((&local_14), (&local_13), fault_status_3);
        let _e158 = (*fault_status_3);
        if (_e158 != 0u) {
            return layout_10_();
        }
        if (_e157.field_0_[3] < 2147483648u) {
            if _e37 {
                local_20 = 0u;
            } else {
                if (_e157.field_0_[3] == 0u) {
                    if (_e157.field_0_[2] == 0u) {
                        if (_e157.field_0_[1] == 0u) {
                            if (_e157.field_0_[0] == 0u) {
                                local_20 = 0u;
                            } else {
                                local_24 = 29u;
                            }
                        } else {
                            local_24 = 29u;
                        }
                    } else {
                        local_24 = 29u;
                    }
                } else {
                    local_24 = 29u;
                }
                let _e181 = local_24;
                if (_e181 == 29u) {
                    local_20 = 2147483648u;
                }
            }
            let _e183 = local_20;
            return layout_10_(1u, layout_5_(layout_0_(array<u32, 4>(_e157.field_0_[0], _e157.field_0_[1], _e157.field_0_[2], (_e157.field_0_[3] | _e183)))));
        } else {
            return layout_10_(0u, layout_5_());
        }
    }
}

fn orbit_tile_body(param_8: u32, param_9: u32, param_10: u32, param_11: u32, param_12: u32, param_13: u32, param_14: u32, param_15: u32, param_16: u32, param_17: u32, param_18: u32, param_19: u32, param_20: u32, fault_status_4: ptr<function, u32>) -> u32 {
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: layout_5_;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;

    if (param_10 == 0u) {
    } else {
        if (param_10 > 2048u) {
        } else {
            let _e33 = (param_12 >> 23u);
            if (_e33 < 65u) {
            } else {
                if (param_12 > 1077936128u) {
                } else {
                    let _e39 = (_e33 - 54u);
                    if (param_8 < (param_10 * param_10)) {
                        if (param_11 == 0u) {
                        } else {
                            if (param_11 > 8192u) {
                            } else {
                                if (param_9 == 0u) {
                                } else {
                                    if (param_9 < param_10) {
                                        if ((param_9 & 1u) == 0u) {
                                            let _e54 = (param_16 & 2147483647u);
                                            if (param_16 < 2147483648u) {
                                                local_25 = 0u;
                                            } else {
                                                if (_e54 == 0u) {
                                                    if (param_15 == 0u) {
                                                        if (param_14 == 0u) {
                                                            if (param_13 == 0u) {
                                                                local_25 = 0u;
                                                            } else {
                                                                local_37 = 19u;
                                                            }
                                                        } else {
                                                            local_37 = 19u;
                                                        }
                                                    } else {
                                                        local_37 = 19u;
                                                    }
                                                } else {
                                                    local_37 = 19u;
                                                }
                                                let _e71 = local_37;
                                                if (_e71 == 19u) {
                                                    local_25 = 2147483648u;
                                                }
                                            }
                                            let _e73 = local_25;
                                            let _e74 = (param_20 & 2147483647u);
                                            if (param_20 < 2147483648u) {
                                                local_26 = 0u;
                                            } else {
                                                if (_e74 == 0u) {
                                                    if (param_19 == 0u) {
                                                        if (param_18 == 0u) {
                                                            if (param_17 == 0u) {
                                                                local_26 = 0u;
                                                            } else {
                                                                local_37 = 25u;
                                                            }
                                                        } else {
                                                            local_37 = 25u;
                                                        }
                                                    } else {
                                                        local_37 = 25u;
                                                    }
                                                } else {
                                                    local_37 = 25u;
                                                }
                                                let _e89 = local_37;
                                                if (_e89 == 25u) {
                                                    local_26 = 2147483648u;
                                                }
                                            }
                                            let _e91 = local_26;
                                            if (param_10 == 0u) {
                                                let _e94 = (*fault_status_4);
                                                if (_e94 == 0u) {
                                                    (*fault_status_4) = 18u;
                                                }
                                                return u32();
                                            }
                                            let _e100 = grid_component_body((param_8 % param_10), param_10, param_12, _e39, fault_status_4);
                                            let _e101 = (*fault_status_4);
                                            if (_e101 != 0u) {
                                                return u32();
                                            }
                                            if (param_10 == 0u) {
                                                let _e107 = (*fault_status_4);
                                                if (_e107 == 0u) {
                                                    (*fault_status_4) = 18u;
                                                }
                                                return u32();
                                            }
                                            let _e113 = grid_component_body((param_8 / param_10), param_10, param_12, _e39, fault_status_4);
                                            let _e114 = (*fault_status_4);
                                            if (_e114 != 0u) {
                                                return u32();
                                            }
                                            let _e123 = impl_Fixed_plus_g2820_body(layout_5_(layout_0_(array<u32, 4>(param_13, param_14, param_15, (_e54 | _e73)))), _e100.field_0_, fault_status_4);
                                            let _e124 = (*fault_status_4);
                                            if (_e124 != 0u) {
                                                return u32();
                                            }
                                            if (_e123.tag == 1u) {
                                                if (_e123.tag != 1u) {
                                                    let _e134 = (*fault_status_4);
                                                    if (_e134 == 0u) {
                                                        (*fault_status_4) = 2u;
                                                    }
                                                    return u32();
                                                }
                                                if (_e113.field_0_.field_0_.field_0_[3] == 0u) {
                                                    if (_e113.field_0_.field_0_.field_0_[2] == 0u) {
                                                        if (_e113.field_0_.field_0_.field_0_[1] == 0u) {
                                                            if (_e113.field_0_.field_0_.field_0_[0] == 0u) {
                                                                local_28 = _e113.field_0_;
                                                            } else {
                                                                local_37 = 31u;
                                                            }
                                                        } else {
                                                            local_37 = 31u;
                                                        }
                                                    } else {
                                                        local_37 = 31u;
                                                    }
                                                } else {
                                                    local_37 = 31u;
                                                }
                                                let _e159 = local_37;
                                                if (_e159 == 31u) {
                                                    local_28 = layout_5_(layout_0_(array<u32, 4>(_e113.field_0_.field_0_.field_0_[0], _e113.field_0_.field_0_.field_0_[1], _e113.field_0_.field_0_.field_0_[2], (_e113.field_0_.field_0_.field_0_[3] ^ 2147483648u))));
                                                }
                                                let _e167 = local_28;
                                                let _e172 = impl_Fixed_plus_g2820_body(layout_5_(layout_0_(array<u32, 4>(param_17, param_18, param_19, (_e74 | _e91)))), _e167, fault_status_4);
                                                let _e173 = (*fault_status_4);
                                                if (_e173 != 0u) {
                                                    return u32();
                                                }
                                                if (_e172.tag == 1u) {
                                                    if (_e172.tag != 1u) {
                                                        let _e183 = (*fault_status_4);
                                                        if (_e183 == 0u) {
                                                            (*fault_status_4) = 2u;
                                                        }
                                                        return u32();
                                                    }
                                                    if (_e123.tag != 1u) {
                                                        let _e191 = (*fault_status_4);
                                                        if (_e191 == 0u) {
                                                            (*fault_status_4) = 2u;
                                                        }
                                                        return u32();
                                                    }
                                                    if ((_e123.variant_1_0_.field_0_.field_0_[3] & 2147483647u) < 2u) {
                                                        if (_e172.tag != 1u) {
                                                            let _e206 = (*fault_status_4);
                                                            if (_e206 == 0u) {
                                                                (*fault_status_4) = 2u;
                                                            }
                                                            return u32();
                                                        }
                                                        if ((_e172.variant_1_0_.field_0_.field_0_[3] & 2147483647u) < 2u) {
                                                            let _e222 = ((_e123.variant_1_0_.field_0_.field_0_[3] << 27u) | (_e123.variant_1_0_.field_0_.field_0_[2] >> 5u));
                                                            let _e229 = ((_e172.variant_1_0_.field_0_.field_0_[3] << 27u) | (_e172.variant_1_0_.field_0_.field_0_[2] >> 5u));
                                                            let _e235 = grid_component_body(((param_10 + param_9) >> 1u), param_10, param_12, _e39, fault_status_4);
                                                            let _e236 = (*fault_status_4);
                                                            if (_e236 != 0u) {
                                                                return u32();
                                                            }
                                                            let _e247 = ((_e235.field_0_.field_0_.field_0_[3] << 27u) | (_e235.field_0_.field_0_.field_0_[2] >> 5u));
                                                            let _e250 = select((0u - _e247), _e247, (_e235.field_0_.field_0_.field_0_[3] < 2147483648u));
                                                            if (_e250 < 134217728u) {
                                                                local_29 = 0u;
                                                                local_30 = 0u;
                                                                local_31 = 0u;
                                                                local_32 = 0u;
                                                                local_33 = 0u;
                                                                local_34 = 0u;
                                                                local_35 = 0u;
                                                                local_36 = 0u;
                                                                loop {
                                                                    let _e259 = local_29;
                                                                    let _e260 = local_30;
                                                                    let _e261 = local_31;
                                                                    let _e262 = local_32;
                                                                    let _e263 = local_33;
                                                                    let _e264 = local_34;
                                                                    let _e265 = local_35;
                                                                    let _e266 = local_36;
                                                                    let _e268 = (_e266 & 65535u);
                                                                    let _e270 = (_e266 >> 16u);
                                                                    let _e271 = (_e264 & 65535u);
                                                                    let _e272 = (_e264 >> 16u);
                                                                    let _e273 = (_e268 * _e271);
                                                                    let _e274 = (_e268 * _e272);
                                                                    let _e275 = (_e270 * _e271);
                                                                    let _e281 = (((_e273 >> 16u) + (_e274 & 65535u)) + (_e275 & 65535u));
                                                                    let _e292 = ((((((_e270 * _e272) + (_e274 >> 16u)) + (_e275 >> 16u)) + (_e281 >> 16u)) << 5u) | ((_e281 << 16u) >> 27u));
                                                                    let _e293 = (_e259 & 65535u);
                                                                    let _e294 = (_e259 >> 16u);
                                                                    let _e295 = (_e293 * _e293);
                                                                    let _e296 = (_e293 * _e294);
                                                                    let _e299 = (_e296 & 65535u);
                                                                    let _e301 = (((_e295 >> 16u) + _e299) + _e299);
                                                                    let _e304 = (_e296 >> 16u);
                                                                    let _e312 = (_e292 + ((((((_e294 * _e294) + _e304) + _e304) + (_e301 >> 16u)) << 5u) | ((_e301 << 16u) >> 27u)));
                                                                    if (_e312 < _e292) {
                                                                        local_38 = 217u;
                                                                        break;
                                                                    } else {
                                                                        let _e316 = (_e312 + 14u);
                                                                        if (_e316 < _e312) {
                                                                            local_38 = 217u;
                                                                            break;
                                                                        } else {
                                                                            if (_e316 < 268435456u) {
                                                                                let _e321 = (_e260 < 2147483648u);
                                                                                let _e323 = select((0u - _e260), _e260, _e321);
                                                                                let _e324 = (_e261 < 2147483648u);
                                                                                let _e326 = select((0u - _e261), _e261, _e324);
                                                                                let _e327 = (_e326 & 65535u);
                                                                                let _e328 = (_e326 >> 16u);
                                                                                let _e329 = (_e327 * _e327);
                                                                                let _e330 = (_e327 * _e328);
                                                                                let _e333 = (_e330 & 65535u);
                                                                                let _e335 = (((_e329 >> 16u) + _e333) + _e333);
                                                                                let _e338 = (_e330 >> 16u);
                                                                                let _e346 = (_e323 & 65535u);
                                                                                let _e347 = (_e323 >> 16u);
                                                                                let _e348 = (_e347 * _e346);
                                                                                let _e349 = (_e348 & 65535u);
                                                                                let _e350 = (_e346 * _e346);
                                                                                let _e353 = (((_e350 >> 16u) + _e349) + _e349);
                                                                                let _e358 = (_e348 >> 16u);
                                                                                let _e366 = ((((((((_e347 * _e347) + _e358) + _e358) + (_e353 >> 16u)) << 5u) | ((_e353 << 16u) >> 27u)) - ((((((_e328 * _e328) + _e338) + _e338) + (_e335 >> 16u)) << 5u) | ((_e335 << 16u) >> 27u))) + select((0u - _e222), _e222, (_e123.variant_1_0_.field_0_.field_0_[3] < 2147483648u)));
                                                                                let _e367 = (_e366 < 2147483648u);
                                                                                if (select((0u - _e366), _e366, _e367) < 268435456u) {
                                                                                    let _e372 = select((0u - _e260), _e260, _e321);
                                                                                    let _e374 = select((0u - _e261), _e261, _e324);
                                                                                    let _e375 = (_e372 & 65535u);
                                                                                    let _e376 = (_e372 >> 16u);
                                                                                    let _e377 = (_e374 & 65535u);
                                                                                    let _e378 = (_e374 >> 16u);
                                                                                    let _e379 = (_e375 * _e377);
                                                                                    let _e380 = (_e375 * _e378);
                                                                                    let _e381 = (_e376 * _e377);
                                                                                    let _e387 = (((_e379 >> 16u) + (_e380 & 65535u)) + (_e381 & 65535u));
                                                                                    let _e398 = ((((((_e376 * _e378) + (_e380 >> 16u)) + (_e381 >> 16u)) + (_e387 >> 16u)) << 5u) | ((_e387 << 16u) >> 27u));
                                                                                    let _e404 = ((select((0u - _e398), _e398, ((_e260 ^ _e261) < 2147483648u)) << 1u) + select((0u - _e229), _e229, (_e172.variant_1_0_.field_0_.field_0_[3] < 2147483648u)));
                                                                                    let _e405 = (_e404 < 2147483648u);
                                                                                    if (select((0u - _e404), _e404, _e405) < 268435456u) {
                                                                                        let _e410 = select((0u - _e261), _e261, _e324);
                                                                                        let _e411 = (_e263 < 2147483648u);
                                                                                        let _e413 = select((0u - _e263), _e263, _e411);
                                                                                        let _e414 = (_e410 & 65535u);
                                                                                        let _e415 = (_e410 >> 16u);
                                                                                        let _e416 = (_e413 & 65535u);
                                                                                        let _e417 = (_e413 >> 16u);
                                                                                        let _e418 = (_e414 * _e416);
                                                                                        let _e419 = (_e414 * _e417);
                                                                                        let _e420 = (_e415 * _e416);
                                                                                        let _e426 = (((_e418 >> 16u) + (_e419 & 65535u)) + (_e420 & 65535u));
                                                                                        let _e437 = ((((((_e415 * _e417) + (_e419 >> 16u)) + (_e420 >> 16u)) + (_e426 >> 16u)) << 5u) | ((_e426 << 16u) >> 27u));
                                                                                        let _e443 = select((0u - _e260), _e260, _e321);
                                                                                        let _e444 = (_e262 < 2147483648u);
                                                                                        let _e446 = select((0u - _e262), _e262, _e444);
                                                                                        let _e447 = (_e443 & 65535u);
                                                                                        let _e448 = (_e443 >> 16u);
                                                                                        let _e449 = (_e446 & 65535u);
                                                                                        let _e450 = (_e446 >> 16u);
                                                                                        let _e451 = (_e447 * _e449);
                                                                                        let _e452 = (_e447 * _e450);
                                                                                        let _e453 = (_e448 * _e449);
                                                                                        let _e459 = (((_e451 >> 16u) + (_e452 & 65535u)) + (_e453 & 65535u));
                                                                                        let _e470 = ((((((_e448 * _e450) + (_e452 >> 16u)) + (_e453 >> 16u)) + (_e459 >> 16u)) << 5u) | ((_e459 << 16u) >> 27u));
                                                                                        let _e477 = (((select((0u - _e470), _e470, ((_e260 ^ _e262) < 2147483648u)) - select((0u - _e437), _e437, ((_e261 ^ _e263) < 2147483648u))) << 1u) + ((((3u * _e250) + 1u) >> 1u) + 4u));
                                                                                        let _e478 = (_e477 < 2147483648u);
                                                                                        if (select((0u - _e477), _e477, _e478) < 268435456u) {
                                                                                            let _e483 = select((0u - _e261), _e261, _e324);
                                                                                            let _e485 = select((0u - _e262), _e262, _e444);
                                                                                            let _e486 = (_e483 & 65535u);
                                                                                            let _e487 = (_e483 >> 16u);
                                                                                            let _e488 = (_e485 & 65535u);
                                                                                            let _e489 = (_e485 >> 16u);
                                                                                            let _e490 = (_e486 * _e488);
                                                                                            let _e491 = (_e486 * _e489);
                                                                                            let _e492 = (_e487 * _e488);
                                                                                            let _e498 = (((_e490 >> 16u) + (_e491 & 65535u)) + (_e492 & 65535u));
                                                                                            let _e509 = ((((((_e487 * _e489) + (_e491 >> 16u)) + (_e492 >> 16u)) + (_e498 >> 16u)) << 5u) | ((_e498 << 16u) >> 27u));
                                                                                            let _e515 = select((0u - _e260), _e260, _e321);
                                                                                            let _e517 = select((0u - _e263), _e263, _e411);
                                                                                            let _e518 = (_e515 & 65535u);
                                                                                            let _e519 = (_e515 >> 16u);
                                                                                            let _e520 = (_e517 & 65535u);
                                                                                            let _e521 = (_e517 >> 16u);
                                                                                            let _e522 = (_e518 * _e520);
                                                                                            let _e523 = (_e518 * _e521);
                                                                                            let _e524 = (_e519 * _e520);
                                                                                            let _e530 = (((_e522 >> 16u) + (_e523 & 65535u)) + (_e524 & 65535u));
                                                                                            let _e541 = ((((((_e519 * _e521) + (_e523 >> 16u)) + (_e524 >> 16u)) + (_e530 >> 16u)) << 5u) | ((_e530 << 16u) >> 27u));
                                                                                            let _e547 = ((select((0u - _e541), _e541, ((_e260 ^ _e263) < 2147483648u)) + select((0u - _e509), _e509, ((_e261 ^ _e262) < 2147483648u))) << 1u);
                                                                                            let _e548 = (_e547 < 2147483648u);
                                                                                            if (select((0u - _e547), _e547, _e548) < 268435456u) {
                                                                                                let _e553 = select((0u - _e477), _e477, _e478);
                                                                                                let _e556 = (_e553 + select((0u - _e547), _e547, _e548));
                                                                                                if (_e556 < _e553) {
                                                                                                    local_38 = 217u;
                                                                                                    break;
                                                                                                } else {
                                                                                                    let _e559 = (_e556 + _e316);
                                                                                                    if (_e559 < _e556) {
                                                                                                        local_38 = 217u;
                                                                                                        break;
                                                                                                    } else {
                                                                                                        if (_e559 < 268435456u) {
                                                                                                            let _e568 = ((select((0u - _e404), _e404, _e405) >> 14u) + 1u);
                                                                                                            let _e570 = ((select((0u - _e366), _e366, _e367) >> 14u) + 1u);
                                                                                                            let _e571 = (_e570 > _e568);
                                                                                                            let _e572 = select(_e568, _e570, _e571);
                                                                                                            if (_e572 > 25000u) {
                                                                                                                local_38 = 232u;
                                                                                                                break;
                                                                                                            } else {
                                                                                                                let _e579 = (_e572 + ((select(_e570, _e568, _e571) * 3u) >> 3u));
                                                                                                                let _e580 = (_e579 << 1u);
                                                                                                                if (_e580 == 0u) {
                                                                                                                    let _e590 = (*fault_status_4);
                                                                                                                    if (_e590 == 0u) {
                                                                                                                        (*fault_status_4) = 18u;
                                                                                                                    }
                                                                                                                    return u32();
                                                                                                                }
                                                                                                                let _e596 = ((((((_e570 * _e570) + (_e568 * _e568)) + (_e579 * _e579)) + (_e580 - 1u)) / _e580) << 14u);
                                                                                                                let _e597 = (_e596 + _e559);
                                                                                                                if (_e597 < _e596) {
                                                                                                                    local_38 = 217u;
                                                                                                                    break;
                                                                                                                } else {
                                                                                                                    if (_e597 < 268435456u) {
                                                                                                                        let _e601 = (_e265 + 1u);
                                                                                                                        if (_e601 < param_11) {
                                                                                                                            if (_e596 > 2147483647u) {
                                                                                                                                local_38 = 217u;
                                                                                                                                break;
                                                                                                                            } else {
                                                                                                                                local_29 = _e559;
                                                                                                                                local_30 = _e366;
                                                                                                                                local_31 = _e404;
                                                                                                                                local_32 = _e477;
                                                                                                                                local_33 = _e547;
                                                                                                                                local_34 = _e316;
                                                                                                                                local_35 = _e601;
                                                                                                                                local_36 = (_e596 * 2u);
                                                                                                                                continue;
                                                                                                                            }
                                                                                                                        } else {
                                                                                                                            local_27 = _e601;
                                                                                                                            local_38 = 2u;
                                                                                                                            break;
                                                                                                                        }
                                                                                                                    } else {
                                                                                                                        local_27 = _e265;
                                                                                                                        local_38 = 2u;
                                                                                                                        break;
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        } else {
                                                                                                            local_27 = _e265;
                                                                                                            local_38 = 2u;
                                                                                                            break;
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            } else {
                                                                                                local_27 = _e265;
                                                                                                local_38 = 2u;
                                                                                                break;
                                                                                            }
                                                                                        } else {
                                                                                            local_27 = _e265;
                                                                                            local_38 = 2u;
                                                                                            break;
                                                                                        }
                                                                                    } else {
                                                                                        local_27 = _e265;
                                                                                        local_38 = 2u;
                                                                                        break;
                                                                                    }
                                                                                } else {
                                                                                    local_27 = _e265;
                                                                                    local_38 = 2u;
                                                                                    break;
                                                                                }
                                                                            } else {
                                                                                local_27 = _e265;
                                                                                local_38 = 2u;
                                                                                break;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                let _e624 = local_38;
                                                                if (_e624 == 217u) {
                                                                    let _e626 = (*fault_status_4);
                                                                    if (_e626 == 0u) {
                                                                        (*fault_status_4) = 17u;
                                                                    }
                                                                    return u32();
                                                                } else {
                                                                    let _e621 = local_38;
                                                                    if (_e621 == 2u) {
                                                                    } else {
                                                                        let _e615 = (*fault_status_4);
                                                                        if (_e615 == 0u) {
                                                                            (*fault_status_4) = 1u;
                                                                        }
                                                                        return u32();
                                                                    }
                                                                }
                                                            } else {
                                                                local_27 = 0u;
                                                            }
                                                        } else {
                                                            local_27 = 0u;
                                                        }
                                                    } else {
                                                        local_27 = 0u;
                                                    }
                                                } else {
                                                    local_27 = 0u;
                                                }
                                            } else {
                                                local_27 = 0u;
                                            }
                                            let _e631 = local_27;
                                            return _e631;
                                        }
                                    }
                                }
                                let _e632 = (*fault_status_4);
                                if (_e632 == 0u) {
                                    (*fault_status_4) = 1u;
                                }
                                return u32();
                            }
                        }
                    }
                    let _e637 = (*fault_status_4);
                    if (_e637 == 0u) {
                        (*fault_status_4) = 1u;
                    }
                    return u32();
                }
            }
            let _e642 = (*fault_status_4);
            if (_e642 == 0u) {
                (*fault_status_4) = 1u;
            }
            return u32();
        }
    }
    let _e647 = (*fault_status_4);
    if (_e647 == 0u) {
        (*fault_status_4) = 1u;
    }
    return u32();
}

fn orbit_region_body(param_21: u32, param_22: u32, param_23: u32, param_24: u32, param_25: u32, param_26: u32, param_27: u32, param_28: u32, param_29: u32, param_30: u32, param_31: u32, param_32: u32, param_33: u32, param_34: u32, fault_status_5: ptr<function, u32>) -> u32 {
    if (param_24 == 0u) {
    } else {
        if (param_24 > 2048u) {
        } else {
            if (param_22 > 1u) {
            } else {
                if (param_23 == 0u) {
                } else {
                    if (param_23 < param_24) {
                        if ((param_23 & 1u) == 0u) {
                            if (param_24 == 0u) {
                                let _e29 = (*fault_status_5);
                                if (_e29 == 0u) {
                                    (*fault_status_5) = 18u;
                                }
                                return u32();
                            }
                            let _e35 = (param_24 - param_23);
                            if ((param_21 % param_24) > _e35) {
                            } else {
                                if (param_24 == 0u) {
                                    let _e39 = (*fault_status_5);
                                    if (_e39 == 0u) {
                                        (*fault_status_5) = 18u;
                                    }
                                    return u32();
                                }
                                if ((param_21 / param_24) > _e35) {
                                } else {
                                    if (param_22 == 0u) {
                                        return param_21;
                                    } else {
                                        let _e51 = (param_21 + ((param_23 >> 1u) * (param_24 + 1u)));
                                        if (_e51 < param_21) {
                                            let _e53 = (*fault_status_5);
                                            if (_e53 == 0u) {
                                                (*fault_status_5) = 17u;
                                            }
                                            return u32();
                                        } else {
                                            let _e58 = orbit_tile_body(_e51, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33, param_34, fault_status_5);
                                            let _e59 = (*fault_status_5);
                                            if (_e59 != 0u) {
                                                return u32();
                                            }
                                            return select(param_21, (param_21 | 2147483648u), (_e58 == param_25));
                                        }
                                    }
                                }
                            }
                            let _e67 = (*fault_status_5);
                            if (_e67 == 0u) {
                                (*fault_status_5) = 1u;
                            }
                            return u32();
                        }
                    }
                }
                let _e72 = (*fault_status_5);
                if (_e72 == 0u) {
                    (*fault_status_5) = 1u;
                }
                return u32();
            }
        }
    }
    let _e77 = (*fault_status_5);
    if (_e77 == 0u) {
        (*fault_status_5) = 1u;
    }
    return u32();
}

@compute @workgroup_size(16, 1, 1) 
fn orbit_region(@builtin(global_invocation_id) invocation: vec3<u32>) {
    var fault_status: u32;

    if (invocation.x >= arrayLength((&checked_inputs))) {
        return;
    }
    if (invocation.x >= arrayLength((&checked_outputs))) {
        return;
    }
    if (invocation.x >= arrayLength((&checked_status))) {
        return;
    }
    let _e14 = checked_inputs[invocation.x];
    let _e17 = checked_params[0];
    let _e19 = checked_params[1];
    let _e21 = checked_params[2];
    let _e23 = checked_params[3];
    let _e25 = checked_params[4];
    let _e27 = checked_params[5];
    let _e29 = checked_params[6];
    let _e31 = checked_params[7];
    let _e33 = checked_params[8];
    let _e35 = checked_params[9];
    let _e37 = checked_params[10];
    let _e39 = checked_params[11];
    let _e41 = checked_params[12];
    fault_status = 0u;
    let _e44 = orbit_region_body(_e14, _e17, _e19, _e21, _e23, _e25, _e27, _e29, _e31, _e33, _e35, _e37, _e39, _e41, (&fault_status));
    let _e45 = fault_status;
    if (_e45 != 0u) {
        checked_status[invocation.x] = _e45;
        return;
    } else {
        checked_outputs[invocation.x] = _e44;
        checked_status[invocation.x] = 0u;
    }
}
