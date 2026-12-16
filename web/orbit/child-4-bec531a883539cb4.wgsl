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
const const_region_3_: array<u32, 8> = array<u32, 8>(0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u);

@group(0) @binding(0) 
var<storage> checked_inputs: array<u32>;
@group(0) @binding(1) 
var<storage, read_write> checked_outputs: array<u32>;
@group(0) @binding(2) 
var<storage, read_write> checked_status: array<u32>;
@group(0) @binding(3) 
var<storage> checked_params: array<u32, 12>;
@group(0) @binding(4) 
var<storage> producer_status: array<u32>;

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

fn interior_q15_body(param_8: bool, param_9: u32, param_10: u32, fault_status_4: ptr<function, u32>) -> bool {
    var local_25: u32;

    if (param_9 < 49152u) {
        if (param_10 < 32768u) {
            let _e10 = (param_10 + 1u);
            if param_8 {
                let _e15 = (select((32768u - param_9), (param_9 - 32768u), (param_9 > 32768u)) + 1u);
                if (((_e15 * _e15) + (_e10 * _e10)) < 67108864u) {
                    return true;
                } else {
                    local_25 = (65536u - param_9);
                }
            } else {
                local_25 = (65536u + param_9);
            }
            let _e25 = local_25;
            let _e32 = select(((73728u - _e25) + 1u), ((_e25 - 73728u) + 1u), (_e25 > 73728u));
            if (_e32 > 32768u) {
                return false;
            } else {
                let _e41 = ((((_e32 * _e32) + (_e10 * _e10)) + 32767u) >> 15u);
                if (_e41 < 32768u) {
                    let _e44 = ((_e41 + _e25) + 1u);
                    if (_e44 < 73728u) {
                        return true;
                    } else {
                        return ((_e41 * (_e44 - 73728u)) < ((param_10 * param_10) >> 2u));
                    }
                } else {
                    return false;
                }
            }
        }
    }
    return false;
}

fn orbit_digits_body(param_11: layout_5_, fault_status_5: ptr<function, u32>) -> array<u32, 8> {
    var local_26: array<u32, 8>;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;

    let _e11 = (param_11.field_0_.field_0_[3] & 2147483647u);
    if (_e11 < 16u) {
        local_26 = array<u32, 8>(((param_11.field_0_.field_0_[0] >> 5u) & 8191u), ((param_11.field_0_.field_0_[0] >> 18u) & 8191u), (((param_11.field_0_.field_0_[0] >> 31u) | (param_11.field_0_.field_0_[1] << 1u)) & 8191u), ((param_11.field_0_.field_0_[1] >> 12u) & 8191u), (((param_11.field_0_.field_0_[1] >> 25u) | (param_11.field_0_.field_0_[2] << 7u)) & 8191u), ((param_11.field_0_.field_0_[2] >> 6u) & 8191u), (param_11.field_0_.field_0_[2] >> 19u), _e11);
        if (param_11.field_0_.field_0_[3] < 2147483648u) {
        } else {
            local_27 = 0u;
            local_28 = 0u;
            loop {
                let _e48 = local_27;
                let _e49 = local_28;
                let _e51 = local_26[_e49];
                let _e52 = (_e51 + _e48);
                if (_e52 < _e51) {
                    local_30 = 16u;
                    break;
                } else {
                    if (8192u < _e52) {
                        local_30 = 16u;
                        break;
                    } else {
                        local_26[_e49] = ((8192u - _e52) & 8191u);
                        let _e65 = select(0u, 1u, !((_e52 == 0u)));
                        local_29 = _e65;
                        let _e66 = (_e49 + 1u);
                        if (_e66 < 7u) {
                            local_27 = _e65;
                            local_28 = _e66;
                            continue;
                        } else {
                            local_30 = 8u;
                            break;
                        }
                    }
                }
            }
            let _e74 = local_30;
            if (_e74 == 16u) {
                let _e76 = (*fault_status_5);
                if (_e76 == 0u) {
                    (*fault_status_5) = 17u;
                }
                return array<u32, 8>();
            } else {
                let _e69 = local_29;
                local_26[7] = (0u - (_e11 + _e69));
            }
        }
        let _e81 = local_26;
        return _e81;
    } else {
        let _e82 = (*fault_status_5);
        if (_e82 == 0u) {
            (*fault_status_5) = 1u;
        }
        return array<u32, 8>();
    }
}

fn lib_preview_math_step_body(param_12: ptr<function, array<u32, 8>>, param_13: ptr<function, array<u32, 8>>, param_14: ptr<function, array<u32, 8>>, param_15: ptr<function, array<u32, 8>>, param_16: ptr<function, u32>, param_17: ptr<function, u32>, param_18: ptr<function, array<u32, 8>>, param_19: ptr<function, array<u32, 8>>, fault_status_6: ptr<function, u32>) {
    let _e10 = (*param_13)[0];
    let _e12 = (*param_12)[0];
    let _e13 = (_e12 + _e10);
    let _e14 = (_e12 - _e10);
    let _e16 = (*param_13)[1];
    let _e18 = (*param_12)[1];
    let _e19 = (_e18 + _e16);
    let _e20 = (_e18 - _e16);
    let _e22 = (*param_13)[2];
    let _e24 = (*param_12)[2];
    let _e25 = (_e24 + _e22);
    let _e26 = (_e24 - _e22);
    let _e28 = (*param_13)[3];
    let _e30 = (*param_12)[3];
    let _e31 = (_e30 + _e28);
    let _e32 = (_e30 - _e28);
    let _e34 = (*param_13)[4];
    let _e36 = (*param_12)[4];
    let _e37 = (_e36 + _e34);
    let _e38 = (_e36 - _e34);
    let _e40 = (*param_13)[5];
    let _e42 = (*param_12)[5];
    let _e43 = (_e42 + _e40);
    let _e44 = (_e42 - _e40);
    let _e46 = (*param_13)[6];
    let _e48 = (*param_12)[6];
    let _e49 = (_e48 + _e46);
    let _e50 = (_e48 - _e46);
    let _e52 = (*param_13)[7];
    let _e54 = (*param_12)[7];
    let _e55 = (_e54 + _e52);
    let _e56 = (_e54 - _e52);
    let _e58 = (*param_16);
    let _e75 = (*param_17);
    let _e121 = (*param_14)[0];
    let _e122 = (((((((((((((((((((_e58 + (_e13 * _e50)) + (_e19 * _e44)) + (_e25 * _e38)) + (_e31 * _e32)) + (_e37 * _e26)) + (_e43 * _e20)) + (_e49 * _e14)) + 2147483648u) >> 13u) - 262144u) + (_e13 * _e56)) + (_e19 * _e50)) + (_e25 * _e44)) + (_e31 * _e38)) + (_e37 * _e32)) + (_e43 * _e26)) + (_e49 * _e20)) + (_e55 * _e14)) + _e121);
    let _e148 = (*param_15)[0];
    let _e149 = (((((((((((((((((((_e75 + ((_e12 * _e46) << 1u)) + ((_e18 * _e40) << 1u)) + ((_e24 * _e34) << 1u)) + ((_e30 * _e28) << 1u)) + ((_e36 * _e22) << 1u)) + ((_e42 * _e16) << 1u)) + ((_e48 * _e10) << 1u)) + 2147483648u) >> 13u) - 262144u) + ((_e12 * _e52) << 1u)) + ((_e18 * _e46) << 1u)) + ((_e24 * _e40) << 1u)) + ((_e30 * _e34) << 1u)) + ((_e36 * _e28) << 1u)) + ((_e42 * _e22) << 1u)) + ((_e48 * _e16) << 1u)) + ((_e54 * _e10) << 1u)) + _e148);
    (*param_18)[0] = (_e122 & 8191u);
    (*param_19)[0] = (_e149 & 8191u);
    let _e176 = (*param_14)[1];
    let _e177 = (((((((((((_e122 + 2147483648u) >> 13u) - 262144u) + (_e19 * _e56)) + (_e25 * _e50)) + (_e31 * _e44)) + (_e37 * _e38)) + (_e43 * _e32)) + (_e49 * _e26)) + (_e55 * _e20)) + _e176);
    let _e200 = (*param_15)[1];
    let _e201 = (((((((((((_e149 + 2147483648u) >> 13u) - 262144u) + ((_e18 * _e52) << 1u)) + ((_e24 * _e46) << 1u)) + ((_e30 * _e40) << 1u)) + ((_e36 * _e34) << 1u)) + ((_e42 * _e28) << 1u)) + ((_e48 * _e22) << 1u)) + ((_e54 * _e16) << 1u)) + _e200);
    (*param_18)[1] = (_e177 & 8191u);
    (*param_19)[1] = (_e201 & 8191u);
    let _e225 = (*param_14)[2];
    let _e226 = ((((((((((_e177 + 2147483648u) >> 13u) - 262144u) + (_e25 * _e56)) + (_e31 * _e50)) + (_e37 * _e44)) + (_e43 * _e38)) + (_e49 * _e32)) + (_e55 * _e26)) + _e225);
    let _e246 = (*param_15)[2];
    let _e247 = ((((((((((_e201 + 2147483648u) >> 13u) - 262144u) + ((_e24 * _e52) << 1u)) + ((_e30 * _e46) << 1u)) + ((_e36 * _e40) << 1u)) + ((_e42 * _e34) << 1u)) + ((_e48 * _e28) << 1u)) + ((_e54 * _e22) << 1u)) + _e246);
    (*param_18)[2] = (_e226 & 8191u);
    (*param_19)[2] = (_e247 & 8191u);
    let _e269 = (*param_14)[3];
    let _e270 = (((((((((_e226 + 2147483648u) >> 13u) - 262144u) + (_e31 * _e56)) + (_e37 * _e50)) + (_e43 * _e44)) + (_e49 * _e38)) + (_e55 * _e32)) + _e269);
    let _e287 = (*param_15)[3];
    let _e288 = (((((((((_e247 + 2147483648u) >> 13u) - 262144u) + ((_e30 * _e52) << 1u)) + ((_e36 * _e46) << 1u)) + ((_e42 * _e40) << 1u)) + ((_e48 * _e34) << 1u)) + ((_e54 * _e28) << 1u)) + _e287);
    (*param_18)[3] = (_e270 & 8191u);
    (*param_19)[3] = (_e288 & 8191u);
    let _e308 = (*param_14)[4];
    let _e309 = ((((((((_e270 + 2147483648u) >> 13u) - 262144u) + (_e37 * _e56)) + (_e43 * _e50)) + (_e49 * _e44)) + (_e55 * _e38)) + _e308);
    let _e323 = (*param_15)[4];
    let _e324 = ((((((((_e288 + 2147483648u) >> 13u) - 262144u) + ((_e36 * _e52) << 1u)) + ((_e42 * _e46) << 1u)) + ((_e48 * _e40) << 1u)) + ((_e54 * _e34) << 1u)) + _e323);
    (*param_18)[4] = (_e309 & 8191u);
    (*param_19)[4] = (_e324 & 8191u);
    let _e342 = (*param_14)[5];
    let _e343 = (((((((_e309 + 2147483648u) >> 13u) - 262144u) + (_e43 * _e56)) + (_e49 * _e50)) + (_e55 * _e44)) + _e342);
    let _e354 = (*param_15)[5];
    let _e355 = (((((((_e324 + 2147483648u) >> 13u) - 262144u) + ((_e42 * _e52) << 1u)) + ((_e48 * _e46) << 1u)) + ((_e54 * _e40) << 1u)) + _e354);
    (*param_18)[5] = (_e343 & 8191u);
    (*param_19)[5] = (_e355 & 8191u);
    let _e371 = (*param_14)[6];
    let _e372 = ((((((_e343 + 2147483648u) >> 13u) - 262144u) + (_e49 * _e56)) + (_e55 * _e50)) + _e371);
    let _e380 = (*param_15)[6];
    let _e381 = ((((((_e355 + 2147483648u) >> 13u) - 262144u) + ((_e48 * _e52) << 1u)) + ((_e54 * _e46) << 1u)) + _e380);
    (*param_18)[6] = (_e372 & 8191u);
    (*param_19)[6] = (_e381 & 8191u);
    let _e395 = (*param_14)[7];
    let _e396 = (((((_e372 + 2147483648u) >> 13u) - 262144u) + (_e55 * _e56)) + _e395);
    let _e401 = (*param_15)[7];
    let _e402 = (((((_e381 + 2147483648u) >> 13u) - 262144u) + ((_e54 * _e52) << 1u)) + _e401);
    (*param_18)[7] = _e396;
    (*param_19)[7] = _e402;
    (*param_16) = (((_e396 + 2147483648u) >> 13u) - 262144u);
    (*param_17) = (((_e402 + 2147483648u) >> 13u) - 262144u);
    return;
}

fn grid_sample_g52e1_body(param_20: u32, param_21: u32, param_22: u32, param_23: u32, param_24: u32, param_25: u32, param_26: u32, param_27: u32, param_28: u32, param_29: u32, param_30: u32, param_31: u32, fault_status_7: ptr<function, u32>) -> u32 {
    var local_31: array<u32, 8>;
    var local_32: array<u32, 8>;
    var local_33: u32;
    var local_34: u32;
    var local_35: array<u32, 8>;
    var local_36: array<u32, 8>;
    var local_37: array<u32, 8>;
    var local_38: array<u32, 8>;
    var local_39: u32;
    var local_40: u32;
    var local_41: u32;
    var local_42: layout_5_;
    var local_43: u32;
    var local_44: u32;
    var local_45: u32;
    var local_46: array<u32, 8>;
    var local_47: array<u32, 8>;
    var local_48: u32;
    var local_49: u32;
    var local_50: u32;
    var local_51: u32;
    var local_52: u32;
    var local_53: u32;
    var local_54: u32;
    var local_55: u32;
    var local_56: u32;
    var local_57: array<u32, 8>;
    var local_58: array<u32, 8>;
    var local_59: u32;
    var local_60: u32;
    var local_61: u32;
    var local_62: u32;
    var local_63: u32;
    var local_64: u32;
    var local_65: bool;
    var local_66: u32;
    var local_67: bool;
    var local_68: u32;
    var local_69: u32;

    if (param_21 == 0u) {
    } else {
        if (param_21 > 2048u) {
        } else {
            let _e57 = (param_23 >> 23u);
            if (_e57 < 65u) {
            } else {
                if (param_23 > 1077936128u) {
                } else {
                    let _e63 = (_e57 - 54u);
                    if (param_20 < (param_21 * param_21)) {
                        if (param_22 == 0u) {
                        } else {
                            if (param_22 > 8192u) {
                            } else {
                                let _e71 = (param_27 & 2147483647u);
                                if (param_27 < 2147483648u) {
                                    local_39 = 0u;
                                } else {
                                    if (_e71 == 0u) {
                                        if (param_26 == 0u) {
                                            if (param_25 == 0u) {
                                                if (param_24 == 0u) {
                                                    local_39 = 0u;
                                                } else {
                                                    local_68 = 14u;
                                                }
                                            } else {
                                                local_68 = 14u;
                                            }
                                        } else {
                                            local_68 = 14u;
                                        }
                                    } else {
                                        local_68 = 14u;
                                    }
                                    let _e88 = local_68;
                                    if (_e88 == 14u) {
                                        local_39 = 2147483648u;
                                    }
                                }
                                let _e90 = local_39;
                                let _e91 = (param_31 & 2147483647u);
                                if (param_31 < 2147483648u) {
                                    local_40 = 0u;
                                } else {
                                    if (_e91 == 0u) {
                                        if (param_30 == 0u) {
                                            if (param_29 == 0u) {
                                                if (param_28 == 0u) {
                                                    local_40 = 0u;
                                                } else {
                                                    local_68 = 20u;
                                                }
                                            } else {
                                                local_68 = 20u;
                                            }
                                        } else {
                                            local_68 = 20u;
                                        }
                                    } else {
                                        local_68 = 20u;
                                    }
                                    let _e106 = local_68;
                                    if (_e106 == 20u) {
                                        local_40 = 2147483648u;
                                    }
                                }
                                let _e108 = local_40;
                                if (param_21 == 0u) {
                                    let _e111 = (*fault_status_7);
                                    if (_e111 == 0u) {
                                        (*fault_status_7) = 18u;
                                    }
                                    return u32();
                                }
                                let _e117 = grid_component_body((param_20 % param_21), param_21, param_23, _e63, fault_status_7);
                                let _e118 = (*fault_status_7);
                                if (_e118 != 0u) {
                                    return u32();
                                }
                                if (param_21 == 0u) {
                                    let _e124 = (*fault_status_7);
                                    if (_e124 == 0u) {
                                        (*fault_status_7) = 18u;
                                    }
                                    return u32();
                                }
                                let _e130 = grid_component_body((param_20 / param_21), param_21, param_23, _e63, fault_status_7);
                                let _e131 = (*fault_status_7);
                                if (_e131 != 0u) {
                                    return u32();
                                }
                                let _e140 = impl_Fixed_plus_g2820_body(layout_5_(layout_0_(array<u32, 4>(param_24, param_25, param_26, (_e71 | _e90)))), _e117.field_0_, fault_status_7);
                                let _e141 = (*fault_status_7);
                                if (_e141 != 0u) {
                                    return u32();
                                }
                                if (_e140.tag == 1u) {
                                    if (_e140.tag != 1u) {
                                        let _e151 = (*fault_status_7);
                                        if (_e151 == 0u) {
                                            (*fault_status_7) = 2u;
                                        }
                                        return u32();
                                    }
                                    if (_e130.field_0_.field_0_.field_0_[3] == 0u) {
                                        if (_e130.field_0_.field_0_.field_0_[2] == 0u) {
                                            if (_e130.field_0_.field_0_.field_0_[1] == 0u) {
                                                if (_e130.field_0_.field_0_.field_0_[0] == 0u) {
                                                    local_42 = _e130.field_0_;
                                                } else {
                                                    local_68 = 26u;
                                                }
                                            } else {
                                                local_68 = 26u;
                                            }
                                        } else {
                                            local_68 = 26u;
                                        }
                                    } else {
                                        local_68 = 26u;
                                    }
                                    let _e176 = local_68;
                                    if (_e176 == 26u) {
                                        local_42 = layout_5_(layout_0_(array<u32, 4>(_e130.field_0_.field_0_.field_0_[0], _e130.field_0_.field_0_.field_0_[1], _e130.field_0_.field_0_.field_0_[2], (_e130.field_0_.field_0_.field_0_[3] ^ 2147483648u))));
                                    }
                                    let _e184 = local_42;
                                    let _e189 = impl_Fixed_plus_g2820_body(layout_5_(layout_0_(array<u32, 4>(param_28, param_29, param_30, (_e91 | _e108)))), _e184, fault_status_7);
                                    let _e190 = (*fault_status_7);
                                    if (_e190 != 0u) {
                                        return u32();
                                    }
                                    if (_e189.tag == 1u) {
                                        if (_e189.tag != 1u) {
                                            let _e200 = (*fault_status_7);
                                            if (_e200 == 0u) {
                                                (*fault_status_7) = 2u;
                                            }
                                            return u32();
                                        }
                                        if (_e189.tag != 1u) {
                                            let _e208 = (*fault_status_7);
                                            if (_e208 == 0u) {
                                                (*fault_status_7) = 2u;
                                            }
                                            return u32();
                                        }
                                        if (_e140.tag != 1u) {
                                            let _e217 = (*fault_status_7);
                                            if (_e217 == 0u) {
                                                (*fault_status_7) = 2u;
                                            }
                                            return u32();
                                        }
                                        let _e226 = (_e140.variant_1_0_.field_0_.field_0_[3] & 2147483647u);
                                        if (_e226 > 1u) {
                                            local_68 = 31u;
                                        } else {
                                            if ((_e189.variant_1_0_.field_0_.field_0_[3] & 2147483647u) == 0u) {
                                                let _e246 = interior_q15_body(!((_e140.variant_1_0_.field_0_.field_0_[3] < 2147483648u)), ((_e226 << 15u) | (_e140.variant_1_0_.field_0_.field_0_[2] >> 17u)), (_e189.variant_1_0_.field_0_.field_0_[2] >> 17u), fault_status_7);
                                                let _e247 = (*fault_status_7);
                                                if (_e247 != 0u) {
                                                    return u32();
                                                }
                                                if _e246 {
                                                    local_41 = 0u;
                                                } else {
                                                    local_68 = 31u;
                                                }
                                            } else {
                                                local_68 = 31u;
                                            }
                                        }
                                        let _e254 = local_68;
                                        if (_e254 == 31u) {
                                            let _e257 = layout_5_(const_region_6_);
                                            let _e258 = orbit_digits_body(_e140.variant_1_0_, fault_status_7);
                                            let _e259 = (*fault_status_7);
                                            if (_e259 != 0u) {
                                                return u32();
                                            }
                                            local_31 = _e258;
                                            let _e263 = orbit_digits_body(_e189.variant_1_0_, fault_status_7);
                                            let _e264 = (*fault_status_7);
                                            if (_e264 != 0u) {
                                                return u32();
                                            }
                                            local_32 = _e263;
                                            let _e268 = orbit_digits_body(_e257, fault_status_7);
                                            let _e269 = (*fault_status_7);
                                            if (_e269 != 0u) {
                                                return u32();
                                            }
                                            let _e273 = orbit_digits_body(_e257, fault_status_7);
                                            let _e274 = (*fault_status_7);
                                            if (_e274 != 0u) {
                                                return u32();
                                            }
                                            local_43 = 0u;
                                            local_44 = 0u;
                                            local_45 = 0u;
                                            local_46 = _e273;
                                            local_47 = _e268;
                                            local_48 = 0u;
                                            loop {
                                                local_68 = 0u;
                                                let _e280 = local_43;
                                                let _e281 = local_44;
                                                let _e282 = local_45;
                                                let _e283 = local_46;
                                                local_57 = _e283;
                                                let _e284 = local_47;
                                                local_58 = _e284;
                                                let _e285 = local_48;
                                                local_59 = _e285;
                                                if (_e285 > param_22) {
                                                    local_41 = 4294967295u;
                                                    local_69 = 7u;
                                                    break;
                                                } else {
                                                    local_60 = _e284[7];
                                                    local_61 = _e284[6];
                                                    let _e293 = ((_e284[7] << 13u) | _e284[6]);
                                                    let _e296 = select((0u - _e293), _e293, (_e293 < 2147483648u));
                                                    local_62 = _e283[7];
                                                    local_63 = _e283[6];
                                                    let _e300 = ((_e283[7] << 13u) | _e283[6]);
                                                    let _e303 = select((0u - _e300), _e300, (_e300 < 2147483648u));
                                                    let _e305 = (_e282 == 2u);
                                                    let _e307 = ((_e281 >> 15u) + 1u);
                                                    let _e313 = select(16381u, (16382u - _e307), _e305);
                                                    let _e316 = select(16387u, (16386u + _e307), _e305);
                                                    if (_e296 > _e316) {
                                                        local_69 = 70u;
                                                        break;
                                                    } else {
                                                        if (_e303 > _e316) {
                                                            local_69 = 70u;
                                                            break;
                                                        } else {
                                                            let _e323 = ((_e296 * _e296) + (_e303 * _e303));
                                                            if (_e323 > (_e316 * _e316)) {
                                                                local_69 = 75u;
                                                                break;
                                                            } else {
                                                                if (_e323 > (_e313 * _e313)) {
                                                                    if _e305 {
                                                                        local_51 = (_e281 >> 2u);
                                                                        local_68 = 52u;
                                                                    } else {
                                                                        if (_e282 == 1u) {
                                                                            local_51 = (_e281 >> 15u);
                                                                            local_68 = 52u;
                                                                        } else {
                                                                            local_52 = 3u;
                                                                        }
                                                                    }
                                                                    let _e336 = local_68;
                                                                    if (_e336 == 52u) {
                                                                        let _e338 = local_51;
                                                                        let _e339 = (3u + _e338);
                                                                        if (_e339 > 67108864u) {
                                                                            local_41 = 4294967295u;
                                                                            local_69 = 7u;
                                                                            break;
                                                                        } else {
                                                                            local_52 = _e339;
                                                                        }
                                                                    }
                                                                    let _e343 = local_52;
                                                                    let _e349 = (((5u * _e343) + 63u) >> 6u);
                                                                    let _e355 = (((_e284[7] << 26u) | (_e284[6] << 13u)) | _e284[5]);
                                                                    local_64 = _e355;
                                                                    let _e356 = (_e355 < 2147483648u);
                                                                    local_65 = _e356;
                                                                    let _e358 = select((0u - _e355), _e355, _e356);
                                                                    let _e363 = (((_e283[7] << 26u) | (_e283[6] << 13u)) | _e283[5]);
                                                                    local_66 = _e363;
                                                                    let _e364 = (_e363 < 2147483648u);
                                                                    local_67 = _e364;
                                                                    let _e366 = select((0u - _e363), _e363, _e364);
                                                                    let _e368 = (_e358 & 65535u);
                                                                    let _e370 = (_e358 >> 16u);
                                                                    let _e372 = (_e368 * _e370);
                                                                    let _e375 = (_e372 & 65535u);
                                                                    let _e378 = (_e372 >> 16u);
                                                                    let _e382 = ((((_e370 * _e370) + _e378) + _e378) + (((((_e368 * _e368) >> 16u) + _e375) + _e375) >> 16u));
                                                                    let _e383 = (_e366 & 65535u);
                                                                    let _e384 = (_e366 >> 16u);
                                                                    let _e386 = (_e383 * _e384);
                                                                    let _e389 = (_e386 & 65535u);
                                                                    let _e392 = (_e386 >> 16u);
                                                                    let _e397 = (_e382 + ((((_e384 * _e384) + _e392) + _e392) + (((((_e383 * _e383) >> 16u) + _e389) + _e389) >> 16u)));
                                                                    if (_e397 < _e382) {
                                                                        local_69 = 150u;
                                                                        break;
                                                                    } else {
                                                                        if (_e397 < (4194304u + _e349)) {
                                                                            if (((_e397 + 2u) + _e349) > 4194304u) {
                                                                                local_41 = 4294967295u;
                                                                                local_69 = 7u;
                                                                                break;
                                                                            }
                                                                        } else {
                                                                            local_69 = 86u;
                                                                            break;
                                                                        }
                                                                    }
                                                                }
                                                                if (_e285 == param_22) {
                                                                    local_41 = 0u;
                                                                    local_69 = 7u;
                                                                    break;
                                                                } else {
                                                                    let _e410 = (_e296 + 1u);
                                                                    let _e411 = (_e303 + 1u);
                                                                    let _e412 = (_e410 > _e411);
                                                                    if (_e282 < 2u) {
                                                                        if (_e281 < 33554432u) {
                                                                            local_54 = _e282;
                                                                            local_55 = _e281;
                                                                            local_56 = _e280;
                                                                        } else {
                                                                            let _e421 = ((_e280 >> 13u) | (_e281 << 19u));
                                                                            let _e422 = (_e421 + 1u);
                                                                            local_54 = (_e282 + 1u);
                                                                            local_55 = ((_e281 >> 13u) + select(0u, 1u, (_e422 < _e421)));
                                                                            local_56 = _e422;
                                                                        }
                                                                    } else {
                                                                        local_54 = _e282;
                                                                        local_55 = _e281;
                                                                        local_56 = _e280;
                                                                    }
                                                                    let _e430 = local_54;
                                                                    let _e431 = local_55;
                                                                    let _e432 = local_56;
                                                                    let _e433 = (_e432 & 65535u);
                                                                    let _e434 = (_e432 >> 16u);
                                                                    let _e437 = (select(_e411, _e410, _e412) + ((select(_e410, _e411, _e412) * 3u) >> 3u));
                                                                    let _e438 = (_e437 << 1u);
                                                                    if (_e438 == 0u) {
                                                                        let _e448 = (*fault_status_7);
                                                                        if (_e448 == 0u) {
                                                                            (*fault_status_7) = 18u;
                                                                        }
                                                                        return u32();
                                                                    }
                                                                    let _e455 = (((((((_e410 * _e410) + (_e411 * _e411)) + (_e437 * _e437)) + (_e438 - 1u)) / _e438) << 1u) + select(1u, _e307, _e305));
                                                                    let _e456 = (_e455 & 65535u);
                                                                    let _e457 = (_e455 >> 16u);
                                                                    let _e458 = (_e433 * _e456);
                                                                    let _e459 = (_e433 * _e457);
                                                                    let _e460 = (_e434 * _e456);
                                                                    let _e466 = (((_e458 >> 16u) + (_e459 & 65535u)) + (_e460 & 65535u));
                                                                    let _e473 = (_e431 & 65535u);
                                                                    let _e474 = (_e431 >> 16u);
                                                                    let _e475 = (_e473 * _e456);
                                                                    let _e476 = (_e473 * _e457);
                                                                    let _e477 = (_e474 * _e456);
                                                                    let _e482 = (((_e475 >> 16u) + (_e476 & 65535u)) + (_e477 & 65535u));
                                                                    let _e485 = ((_e475 & 65535u) | (_e482 << 16u));
                                                                    let _e486 = (_e485 + ((((_e434 * _e457) + (_e459 >> 16u)) + (_e460 >> 16u)) + (_e466 >> 16u)));
                                                                    let _e498 = (((((_e474 * _e457) + (_e476 >> 16u)) + (_e477 >> 16u)) + (_e482 >> 16u)) + select(0u, 1u, (_e486 < _e485)));
                                                                    if (_e498 < 512u) {
                                                                        let _e506 = ((((_e458 & 65535u) | (_e466 << 16u)) >> 13u) | (_e486 << 19u));
                                                                        let _e507 = (_e506 + 2u);
                                                                        let _e515 = (((_e486 >> 13u) | (_e498 << 19u)) + select(0u, 1u, (_e507 < _e506)));
                                                                        if (_e515 < 268435456u) {
                                                                            local_33 = 0u;
                                                                            local_34 = 0u;
                                                                            local_35 = const_region_3_;
                                                                            local_36 = const_region_3_;
                                                                            local_37 = _e284;
                                                                            local_38 = _e283;
                                                                            lib_preview_math_step_body((&local_37), (&local_38), (&local_31), (&local_32), (&local_33), (&local_34), (&local_35), (&local_36), fault_status_7);
                                                                            let _e518 = (*fault_status_7);
                                                                            if (_e518 != 0u) {
                                                                                return u32();
                                                                            }
                                                                            let _e522 = local_35;
                                                                            let _e523 = local_36;
                                                                            local_43 = _e507;
                                                                            local_44 = _e515;
                                                                            local_45 = _e430;
                                                                            local_46 = _e523;
                                                                            local_47 = _e522;
                                                                            local_48 = (_e285 + 1u);
                                                                            continue;
                                                                        } else {
                                                                            local_41 = 4294967295u;
                                                                            local_69 = 7u;
                                                                            break;
                                                                        }
                                                                    } else {
                                                                        local_41 = 4294967295u;
                                                                        local_69 = 7u;
                                                                        break;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            let _e744 = local_69;
                                            if (_e744 == 7u) {
                                            } else {
                                                let _e670 = local_69;
                                                if (_e670 == 70u) {
                                                    let _e672 = local_58;
                                                    let _e674 = local_60;
                                                    let _e676 = local_61;
                                                    let _e679 = (((_e674 << 26u) | (_e676 << 13u)) | _e672[5]);
                                                    let _e682 = select((0u - _e679), _e679, (_e679 < 2147483648u));
                                                    let _e683 = local_62;
                                                    let _e685 = local_63;
                                                    let _e688 = local_57;
                                                    let _e690 = (((_e683 << 26u) | (_e685 << 13u)) | _e688[5]);
                                                    let _e693 = select((0u - _e690), _e690, (_e690 < 2147483648u));
                                                    let _e694 = (_e682 & 65535u);
                                                    let _e695 = (_e682 >> 16u);
                                                    let _e697 = (_e694 * _e695);
                                                    let _e700 = (_e697 & 65535u);
                                                    let _e703 = (_e697 >> 16u);
                                                    let _e707 = ((((_e695 * _e695) + _e703) + _e703) + (((((_e694 * _e694) >> 16u) + _e700) + _e700) >> 16u));
                                                    let _e708 = (_e693 & 65535u);
                                                    let _e709 = (_e693 >> 16u);
                                                    let _e711 = (_e708 * _e709);
                                                    let _e714 = (_e711 & 65535u);
                                                    let _e717 = (_e711 >> 16u);
                                                    let _e722 = (_e707 + ((((_e709 * _e709) + _e717) + _e717) + (((((_e708 * _e708) >> 16u) + _e714) + _e714) >> 16u)));
                                                    if (_e722 < _e707) {
                                                        let _e724 = (*fault_status_7);
                                                        if (_e724 == 0u) {
                                                            (*fault_status_7) = 17u;
                                                        }
                                                        return u32();
                                                    } else {
                                                        let _e729 = (_e722 >> 6u);
                                                        if (_e729 > 65536u) {
                                                            if (_e729 == 0u) {
                                                                let _e733 = (*fault_status_7);
                                                                if (_e733 == 0u) {
                                                                    (*fault_status_7) = 18u;
                                                                }
                                                                return u32();
                                                            }
                                                            local_49 = (4294967295u / _e729);
                                                        } else {
                                                            local_49 = 65535u;
                                                        }
                                                        let _e739 = local_49;
                                                        let _e740 = local_59;
                                                        local_41 = ((_e740 << 16u) | _e739);
                                                    }
                                                } else {
                                                    let _e596 = local_69;
                                                    if (_e596 == 75u) {
                                                        let _e598 = local_58;
                                                        let _e600 = local_60;
                                                        let _e602 = local_61;
                                                        let _e605 = (((_e600 << 26u) | (_e602 << 13u)) | _e598[5]);
                                                        let _e608 = select((0u - _e605), _e605, (_e605 < 2147483648u));
                                                        let _e609 = local_62;
                                                        let _e611 = local_63;
                                                        let _e614 = local_57;
                                                        let _e616 = (((_e609 << 26u) | (_e611 << 13u)) | _e614[5]);
                                                        let _e619 = select((0u - _e616), _e616, (_e616 < 2147483648u));
                                                        let _e620 = (_e608 & 65535u);
                                                        let _e621 = (_e608 >> 16u);
                                                        let _e623 = (_e620 * _e621);
                                                        let _e626 = (_e623 & 65535u);
                                                        let _e629 = (_e623 >> 16u);
                                                        let _e633 = ((((_e621 * _e621) + _e629) + _e629) + (((((_e620 * _e620) >> 16u) + _e626) + _e626) >> 16u));
                                                        let _e634 = (_e619 & 65535u);
                                                        let _e635 = (_e619 >> 16u);
                                                        let _e637 = (_e634 * _e635);
                                                        let _e640 = (_e637 & 65535u);
                                                        let _e643 = (_e637 >> 16u);
                                                        let _e648 = (_e633 + ((((_e635 * _e635) + _e643) + _e643) + (((((_e634 * _e634) >> 16u) + _e640) + _e640) >> 16u)));
                                                        if (_e648 < _e633) {
                                                            let _e650 = (*fault_status_7);
                                                            if (_e650 == 0u) {
                                                                (*fault_status_7) = 17u;
                                                            }
                                                            return u32();
                                                        } else {
                                                            let _e655 = (_e648 >> 6u);
                                                            if (_e655 > 65536u) {
                                                                if (_e655 == 0u) {
                                                                    let _e659 = (*fault_status_7);
                                                                    if (_e659 == 0u) {
                                                                        (*fault_status_7) = 18u;
                                                                    }
                                                                    return u32();
                                                                }
                                                                local_50 = (4294967295u / _e655);
                                                            } else {
                                                                local_50 = 65535u;
                                                            }
                                                            let _e665 = local_50;
                                                            let _e666 = local_59;
                                                            local_41 = ((_e666 << 16u) | _e665);
                                                        }
                                                    } else {
                                                        let _e588 = local_69;
                                                        if (_e588 == 150u) {
                                                            let _e590 = (*fault_status_7);
                                                            if (_e590 == 0u) {
                                                                (*fault_status_7) = 17u;
                                                            }
                                                            return u32();
                                                        } else {
                                                            let _e527 = local_64;
                                                            let _e529 = local_65;
                                                            let _e530 = local_64;
                                                            let _e531 = select((0u - _e527), _e530, _e529);
                                                            let _e532 = local_66;
                                                            let _e534 = local_67;
                                                            let _e535 = local_66;
                                                            let _e536 = select((0u - _e532), _e535, _e534);
                                                            let _e537 = (_e531 & 65535u);
                                                            let _e538 = (_e531 >> 16u);
                                                            let _e540 = (_e537 * _e538);
                                                            let _e543 = (_e540 & 65535u);
                                                            let _e546 = (_e540 >> 16u);
                                                            let _e550 = ((((_e538 * _e538) + _e546) + _e546) + (((((_e537 * _e537) >> 16u) + _e543) + _e543) >> 16u));
                                                            let _e551 = (_e536 & 65535u);
                                                            let _e552 = (_e536 >> 16u);
                                                            let _e554 = (_e551 * _e552);
                                                            let _e557 = (_e554 & 65535u);
                                                            let _e560 = (_e554 >> 16u);
                                                            let _e565 = (_e550 + ((((_e552 * _e552) + _e560) + _e560) + (((((_e551 * _e551) >> 16u) + _e557) + _e557) >> 16u)));
                                                            if (_e565 < _e550) {
                                                                let _e567 = (*fault_status_7);
                                                                if (_e567 == 0u) {
                                                                    (*fault_status_7) = 17u;
                                                                }
                                                                return u32();
                                                            } else {
                                                                let _e572 = (_e565 >> 6u);
                                                                if (_e572 > 65536u) {
                                                                    if (_e572 == 0u) {
                                                                        let _e577 = (*fault_status_7);
                                                                        if (_e577 == 0u) {
                                                                            (*fault_status_7) = 18u;
                                                                        }
                                                                        return u32();
                                                                    }
                                                                    local_53 = (4294967295u / _e572);
                                                                } else {
                                                                    local_53 = 65535u;
                                                                }
                                                                let _e583 = local_53;
                                                                let _e584 = local_59;
                                                                local_41 = ((_e584 << 16u) | _e583);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        local_41 = 4294967295u;
                                    }
                                } else {
                                    local_41 = 4294967295u;
                                }
                                let _e746 = local_41;
                                return _e746;
                            }
                        }
                    }
                    let _e747 = (*fault_status_7);
                    if (_e747 == 0u) {
                        (*fault_status_7) = 1u;
                    }
                    return u32();
                }
            }
            let _e752 = (*fault_status_7);
            if (_e752 == 0u) {
                (*fault_status_7) = 1u;
            }
            return u32();
        }
    }
    let _e757 = (*fault_status_7);
    if (_e757 == 0u) {
        (*fault_status_7) = 1u;
    }
    return u32();
}

fn repair_digits_body(param_32: layout_5_, fault_status_8: ptr<function, u32>) -> array<u32, 14> {
    var local_70: array<u32, 8>;
    var local_71: u32;
    var local_72: u32;
    var local_73: u32;
    var local_74: u32;
    var local_75: u32;

    let _e8 = orbit_digits_body(param_32, fault_status_8);
    let _e9 = (*fault_status_8);
    if (_e9 != 0u) {
        return array<u32, 14>();
    }
    local_70 = _e8;
    let _e17 = (param_32.field_0_.field_0_[0] & 31u);
    if (param_32.field_0_.field_0_[3] < 2147483648u) {
        local_73 = _e17;
    } else {
        if (_e17 == 0u) {
        } else {
            local_71 = 1u;
            local_72 = 0u;
            loop {
                let _e25 = local_71;
                let _e26 = local_72;
                let _e28 = local_70[_e26];
                let _e30 = (8192u + _e28);
                if (_e30 < 8192u) {
                    local_75 = 20u;
                    break;
                } else {
                    if (_e30 < _e25) {
                        local_75 = 20u;
                        break;
                    } else {
                        local_70[_e26] = ((_e30 - _e25) & 8191u);
                        let _e41 = select(0u, 1u, (_e28 < _e25));
                        local_74 = _e41;
                        let _e42 = (_e26 + 1u);
                        if (_e42 < 7u) {
                            local_71 = _e41;
                            local_72 = _e42;
                            continue;
                        } else {
                            local_75 = 9u;
                            break;
                        }
                    }
                }
            }
            let _e51 = local_75;
            if (_e51 == 20u) {
                let _e53 = (*fault_status_8);
                if (_e53 == 0u) {
                    (*fault_status_8) = 17u;
                }
                return array<u32, 14>();
            } else {
                let _e47 = local_70[7];
                let _e48 = local_74;
                local_70[7] = (_e47 - _e48);
            }
        }
        local_73 = ((32u - _e17) & 31u);
    }
    let _e61 = local_73;
    let _e65 = local_70[0];
    let _e67 = local_70[1];
    let _e69 = local_70[2];
    let _e71 = local_70[3];
    let _e73 = local_70[4];
    let _e75 = local_70[5];
    let _e77 = local_70[6];
    let _e79 = local_70[7];
    return array<u32, 14>(0u, 0u, 0u, 0u, 0u, (_e61 << 8u), _e65, _e67, _e69, _e71, _e73, _e75, _e77, _e79);
}

fn grid_repair_body(param_33: u32, param_34: u32, param_35: u32, param_36: u32, param_37: u32, param_38: u32, param_39: u32, param_40: u32, param_41: u32, param_42: u32, param_43: u32, param_44: u32, fault_status_9: ptr<function, u32>) -> u32 {
    var local_76: u32;
    var local_77: u32;
    var local_78: u32;
    var local_79: layout_5_;
    var local_80: u32;
    var local_81: u32;
    var local_82: array<u32, 14>;
    var local_83: array<u32, 14>;
    var local_84: u32;
    var local_85: u32;
    var local_86: u32;
    var local_87: u32;
    var local_88: u32;
    var local_89: u32;
    var local_90: bool;
    var local_91: u32;
    var local_92: bool;
    var local_93: u32;
    var local_94: u32;

    if (param_34 == 0u) {
    } else {
        if (param_34 > 2048u) {
        } else {
            let _e37 = (param_36 >> 23u);
            if (_e37 < 65u) {
            } else {
                if (param_36 > 1077936128u) {
                } else {
                    let _e43 = (_e37 - 54u);
                    if (param_33 < (param_34 * param_34)) {
                        if (param_35 == 0u) {
                        } else {
                            if (param_35 > 8192u) {
                            } else {
                                let _e51 = (param_40 & 2147483647u);
                                if (param_40 < 2147483648u) {
                                    local_76 = 0u;
                                } else {
                                    if (_e51 == 0u) {
                                        if (param_39 == 0u) {
                                            if (param_38 == 0u) {
                                                if (param_37 == 0u) {
                                                    local_76 = 0u;
                                                } else {
                                                    local_93 = 14u;
                                                }
                                            } else {
                                                local_93 = 14u;
                                            }
                                        } else {
                                            local_93 = 14u;
                                        }
                                    } else {
                                        local_93 = 14u;
                                    }
                                    let _e68 = local_93;
                                    if (_e68 == 14u) {
                                        local_76 = 2147483648u;
                                    }
                                }
                                let _e70 = local_76;
                                let _e71 = (param_44 & 2147483647u);
                                if (param_44 < 2147483648u) {
                                    local_77 = 0u;
                                } else {
                                    if (_e71 == 0u) {
                                        if (param_43 == 0u) {
                                            if (param_42 == 0u) {
                                                if (param_41 == 0u) {
                                                    local_77 = 0u;
                                                } else {
                                                    local_93 = 20u;
                                                }
                                            } else {
                                                local_93 = 20u;
                                            }
                                        } else {
                                            local_93 = 20u;
                                        }
                                    } else {
                                        local_93 = 20u;
                                    }
                                    let _e86 = local_93;
                                    if (_e86 == 20u) {
                                        local_77 = 2147483648u;
                                    }
                                }
                                let _e88 = local_77;
                                if (param_34 == 0u) {
                                    let _e91 = (*fault_status_9);
                                    if (_e91 == 0u) {
                                        (*fault_status_9) = 18u;
                                    }
                                    return u32();
                                }
                                let _e97 = grid_component_body((param_33 % param_34), param_34, param_36, _e43, fault_status_9);
                                let _e98 = (*fault_status_9);
                                if (_e98 != 0u) {
                                    return u32();
                                }
                                if (param_34 == 0u) {
                                    let _e104 = (*fault_status_9);
                                    if (_e104 == 0u) {
                                        (*fault_status_9) = 18u;
                                    }
                                    return u32();
                                }
                                let _e110 = grid_component_body((param_33 / param_34), param_34, param_36, _e43, fault_status_9);
                                let _e111 = (*fault_status_9);
                                if (_e111 != 0u) {
                                    return u32();
                                }
                                let _e120 = impl_Fixed_plus_g2820_body(layout_5_(layout_0_(array<u32, 4>(param_37, param_38, param_39, (_e51 | _e70)))), _e97.field_0_, fault_status_9);
                                let _e121 = (*fault_status_9);
                                if (_e121 != 0u) {
                                    return u32();
                                }
                                if (_e120.tag == 1u) {
                                    if (_e120.tag != 1u) {
                                        let _e131 = (*fault_status_9);
                                        if (_e131 == 0u) {
                                            (*fault_status_9) = 2u;
                                        }
                                        return u32();
                                    }
                                    if (_e110.field_0_.field_0_.field_0_[3] == 0u) {
                                        if (_e110.field_0_.field_0_.field_0_[2] == 0u) {
                                            if (_e110.field_0_.field_0_.field_0_[1] == 0u) {
                                                if (_e110.field_0_.field_0_.field_0_[0] == 0u) {
                                                    local_79 = _e110.field_0_;
                                                } else {
                                                    local_93 = 26u;
                                                }
                                            } else {
                                                local_93 = 26u;
                                            }
                                        } else {
                                            local_93 = 26u;
                                        }
                                    } else {
                                        local_93 = 26u;
                                    }
                                    let _e156 = local_93;
                                    if (_e156 == 26u) {
                                        local_79 = layout_5_(layout_0_(array<u32, 4>(_e110.field_0_.field_0_.field_0_[0], _e110.field_0_.field_0_.field_0_[1], _e110.field_0_.field_0_.field_0_[2], (_e110.field_0_.field_0_.field_0_[3] ^ 2147483648u))));
                                    }
                                    let _e164 = local_79;
                                    let _e169 = impl_Fixed_plus_g2820_body(layout_5_(layout_0_(array<u32, 4>(param_41, param_42, param_43, (_e71 | _e88)))), _e164, fault_status_9);
                                    let _e170 = (*fault_status_9);
                                    if (_e170 != 0u) {
                                        return u32();
                                    }
                                    if (_e169.tag == 1u) {
                                        if (_e169.tag != 1u) {
                                            let _e180 = (*fault_status_9);
                                            if (_e180 == 0u) {
                                                (*fault_status_9) = 2u;
                                            }
                                            return u32();
                                        }
                                        if (_e169.tag != 1u) {
                                            let _e188 = (*fault_status_9);
                                            if (_e188 == 0u) {
                                                (*fault_status_9) = 2u;
                                            }
                                            return u32();
                                        }
                                        if (_e120.tag != 1u) {
                                            let _e197 = (*fault_status_9);
                                            if (_e197 == 0u) {
                                                (*fault_status_9) = 2u;
                                            }
                                            return u32();
                                        }
                                        let _e203 = repair_digits_body(_e120.variant_1_0_, fault_status_9);
                                        let _e204 = (*fault_status_9);
                                        if (_e204 != 0u) {
                                            return u32();
                                        }
                                        let _e222 = repair_digits_body(_e169.variant_1_0_, fault_status_9);
                                        let _e223 = (*fault_status_9);
                                        if (_e223 != 0u) {
                                            return u32();
                                        }
                                        local_80 = 0u;
                                        local_81 = 0u;
                                        local_82 = _e222;
                                        local_83 = _e203;
                                        local_84 = 1u;
                                        loop {
                                            let _e242 = local_80;
                                            let _e243 = local_81;
                                            let _e244 = local_82;
                                            let _e245 = local_83;
                                            let _e246 = local_84;
                                            local_88 = _e246;
                                            if (_e246 > param_35) {
                                                local_78 = 4294967295u;
                                                local_94 = 7u;
                                                break;
                                            } else {
                                                let _e251 = (_e243 == 117u);
                                                let _e266 = (((_e245[13] << 26u) | (_e245[12] << 13u)) | _e245[11]);
                                                local_89 = _e266;
                                                let _e267 = (_e266 < 2147483648u);
                                                local_90 = _e267;
                                                let _e269 = select((0u - _e266), _e266, _e267);
                                                let _e276 = (((_e244[13] << 26u) | (_e244[12] << 13u)) | _e244[11]);
                                                local_91 = _e276;
                                                let _e277 = (_e276 < 2147483648u);
                                                local_92 = _e277;
                                                let _e279 = select((0u - _e276), _e276, _e277);
                                                let _e281 = (_e269 & 65535u);
                                                let _e283 = (_e269 >> 16u);
                                                let _e285 = (_e281 * _e283);
                                                let _e288 = (_e285 & 65535u);
                                                let _e291 = (_e285 >> 16u);
                                                let _e295 = ((((_e283 * _e283) + _e291) + _e291) + (((((_e281 * _e281) >> 16u) + _e288) + _e288) >> 16u));
                                                let _e296 = (_e279 & 65535u);
                                                let _e297 = (_e279 >> 16u);
                                                let _e299 = (_e296 * _e297);
                                                let _e302 = (_e299 & 65535u);
                                                let _e305 = (_e299 >> 16u);
                                                let _e310 = (_e295 + ((((_e297 * _e297) + _e305) + _e305) + (((((_e296 * _e296) >> 16u) + _e302) + _e302) >> 16u)));
                                                if (_e310 < _e295) {
                                                    local_94 = 143u;
                                                    break;
                                                } else {
                                                    if (_e310 < select(4194308u, 4194386u, _e251)) {
                                                        if (((_e310 + 2u) + select(4u, 82u, _e251)) > 4194304u) {
                                                            local_78 = 4294967295u;
                                                            local_94 = 7u;
                                                            break;
                                                        } else {
                                                            if (_e246 == param_35) {
                                                                local_78 = 0u;
                                                                local_94 = 7u;
                                                                break;
                                                            } else {
                                                                let _e323 = ((_e245[13] << 13u) | _e245[12]);
                                                                let _e326 = select((0u - _e323), _e323, (_e323 < 2147483648u));
                                                                let _e327 = (_e326 + 1u);
                                                                if (_e327 < _e326) {
                                                                    local_94 = 84u;
                                                                    break;
                                                                } else {
                                                                    let _e331 = ((_e244[13] << 13u) | _e244[12]);
                                                                    let _e334 = select((0u - _e331), _e331, (_e331 < 2147483648u));
                                                                    let _e335 = (_e334 + 1u);
                                                                    if (_e335 < _e334) {
                                                                        local_94 = 84u;
                                                                        break;
                                                                    } else {
                                                                        let _e338 = (_e327 > _e335);
                                                                        let _e339 = select(_e335, _e327, _e338);
                                                                        if (_e339 == 0u) {
                                                                            local_94 = 121u;
                                                                            break;
                                                                        } else {
                                                                            if (_e339 > 25000u) {
                                                                                local_94 = 121u;
                                                                                break;
                                                                            } else {
                                                                                let _e350 = (_e339 + ((select(_e327, _e335, _e338) * 3u) >> 3u));
                                                                                let _e351 = (_e350 << 1u);
                                                                                if (_e351 == 0u) {
                                                                                    let _e361 = (*fault_status_9);
                                                                                    if (_e361 == 0u) {
                                                                                        (*fault_status_9) = 18u;
                                                                                    }
                                                                                    return u32();
                                                                                }
                                                                                let _e368 = (((((((_e327 * _e327) + (_e335 * _e335)) + (_e350 * _e350)) + (_e351 - 1u)) / _e351) << 1u) + 1u);
                                                                                let _e369 = (_e242 & 65535u);
                                                                                let _e370 = (_e242 >> 16u);
                                                                                let _e371 = (_e368 & 65535u);
                                                                                let _e372 = (_e368 >> 16u);
                                                                                let _e373 = (_e369 * _e371);
                                                                                let _e374 = (_e369 * _e372);
                                                                                let _e375 = (_e370 * _e371);
                                                                                let _e381 = (((_e373 >> 16u) + (_e374 & 65535u)) + (_e375 & 65535u));
                                                                                let _e394 = ((((((_e370 * _e372) + (_e374 >> 16u)) + (_e375 >> 16u)) + (_e381 >> 16u)) << 19u) | (((_e373 & 65535u) | (_e381 << 16u)) >> 13u));
                                                                                let _e395 = (_e394 + 2u);
                                                                                if (_e395 < _e394) {
                                                                                    local_94 = 84u;
                                                                                    break;
                                                                                } else {
                                                                                    if (_e395 < 536870912u) {
                                                                                        local_86 = _e395;
                                                                                        local_87 = _e243;
                                                                                    } else {
                                                                                        let _e401 = (_e395 + 8191u);
                                                                                        if (_e401 < _e395) {
                                                                                            local_94 = 84u;
                                                                                            break;
                                                                                        } else {
                                                                                            let _e405 = (_e243 + 13u);
                                                                                            if (_e405 < _e243) {
                                                                                                local_94 = 84u;
                                                                                                break;
                                                                                            } else {
                                                                                                if (_e405 > 117u) {
                                                                                                    local_78 = 4294967295u;
                                                                                                    local_94 = 7u;
                                                                                                    break;
                                                                                                } else {
                                                                                                    local_86 = (_e401 >> 13u);
                                                                                                    local_87 = _e405;
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                    let _e410 = local_86;
                                                                                    let _e411 = local_87;
                                                                                    let _e414 = (_e245[0] + _e244[0]);
                                                                                    let _e415 = (_e245[0] - _e244[0]);
                                                                                    let _e418 = (_e245[1] + _e244[1]);
                                                                                    let _e419 = (_e245[1] - _e244[1]);
                                                                                    let _e422 = (_e245[2] + _e244[2]);
                                                                                    let _e423 = (_e245[2] - _e244[2]);
                                                                                    let _e426 = (_e245[3] + _e244[3]);
                                                                                    let _e427 = (_e245[3] - _e244[3]);
                                                                                    let _e430 = (_e245[4] + _e244[4]);
                                                                                    let _e431 = (_e245[4] - _e244[4]);
                                                                                    let _e434 = (_e245[5] + _e244[5]);
                                                                                    let _e435 = (_e245[5] - _e244[5]);
                                                                                    let _e438 = (_e245[6] + _e244[6]);
                                                                                    let _e439 = (_e245[6] - _e244[6]);
                                                                                    let _e442 = (_e245[7] + _e244[7]);
                                                                                    let _e443 = (_e245[7] - _e244[7]);
                                                                                    let _e446 = (_e245[8] + _e244[8]);
                                                                                    let _e447 = (_e245[8] - _e244[8]);
                                                                                    let _e450 = (_e245[9] + _e244[9]);
                                                                                    let _e451 = (_e245[9] - _e244[9]);
                                                                                    let _e454 = (_e245[10] + _e244[10]);
                                                                                    let _e455 = (_e245[10] - _e244[10]);
                                                                                    let _e456 = (_e245[11] + _e244[11]);
                                                                                    let _e457 = (_e245[11] - _e244[11]);
                                                                                    let _e458 = (_e245[12] + _e244[12]);
                                                                                    let _e459 = (_e245[12] - _e244[12]);
                                                                                    let _e460 = (_e245[13] + _e244[13]);
                                                                                    let _e461 = (_e245[13] - _e244[13]);
                                                                                    let _e560 = (((((((((((((((((((((((((((((((_e414 * _e459) + (_e418 * _e457)) + (_e422 * _e455)) + (_e426 * _e451)) + (_e430 * _e447)) + (_e434 * _e443)) + (_e438 * _e439)) + (_e442 * _e435)) + (_e446 * _e431)) + (_e450 * _e427)) + (_e454 * _e423)) + (_e456 * _e419)) + (_e458 * _e415)) + 2147483648u) >> 13u) - 262144u) + (_e414 * _e461)) + (_e418 * _e459)) + (_e422 * _e457)) + (_e426 * _e455)) + (_e430 * _e451)) + (_e434 * _e447)) + (_e438 * _e443)) + (_e442 * _e439)) + (_e446 * _e435)) + (_e450 * _e431)) + (_e454 * _e427)) + (_e456 * _e423)) + (_e458 * _e419)) + (_e460 * _e415)) + _e203[0]);
                                                                                    let _e603 = ((((((((((((((((((((((((((((((((_e245[0] * _e244[12]) << 1u) + ((_e245[1] * _e244[11]) << 1u)) + ((_e245[2] * _e244[10]) << 1u)) + ((_e245[3] * _e244[9]) << 1u)) + ((_e245[4] * _e244[8]) << 1u)) + ((_e245[5] * _e244[7]) << 1u)) + ((_e245[6] * _e244[6]) << 1u)) + ((_e245[7] * _e244[5]) << 1u)) + ((_e245[8] * _e244[4]) << 1u)) + ((_e245[9] * _e244[3]) << 1u)) + ((_e245[10] * _e244[2]) << 1u)) + ((_e245[11] * _e244[1]) << 1u)) + ((_e245[12] * _e244[0]) << 1u)) + 2147483648u) >> 13u) - 262144u) + ((_e245[0] * _e244[13]) << 1u)) + ((_e245[1] * _e244[12]) << 1u)) + ((_e245[2] * _e244[11]) << 1u)) + ((_e245[3] * _e244[10]) << 1u)) + ((_e245[4] * _e244[9]) << 1u)) + ((_e245[5] * _e244[8]) << 1u)) + ((_e245[6] * _e244[7]) << 1u)) + ((_e245[7] * _e244[6]) << 1u)) + ((_e245[8] * _e244[5]) << 1u)) + ((_e245[9] * _e244[4]) << 1u)) + ((_e245[10] * _e244[3]) << 1u)) + ((_e245[11] * _e244[2]) << 1u)) + ((_e245[12] * _e244[1]) << 1u)) + ((_e245[13] * _e244[0]) << 1u)) + _e222[0]);
                                                                                    let _e638 = (((((((((((((((((_e560 + 2147483648u) >> 13u) - 262144u) + (_e418 * _e461)) + (_e422 * _e459)) + (_e426 * _e457)) + (_e430 * _e455)) + (_e434 * _e451)) + (_e438 * _e447)) + (_e442 * _e443)) + (_e446 * _e439)) + (_e450 * _e435)) + (_e454 * _e431)) + (_e456 * _e427)) + (_e458 * _e423)) + (_e460 * _e419)) + _e203[1]);
                                                                                    let _e678 = (((((((((((((((((_e603 + 2147483648u) >> 13u) - 262144u) + ((_e245[1] * _e244[13]) << 1u)) + ((_e245[2] * _e244[12]) << 1u)) + ((_e245[3] * _e244[11]) << 1u)) + ((_e245[4] * _e244[10]) << 1u)) + ((_e245[5] * _e244[9]) << 1u)) + ((_e245[6] * _e244[8]) << 1u)) + ((_e245[7] * _e244[7]) << 1u)) + ((_e245[8] * _e244[6]) << 1u)) + ((_e245[9] * _e244[5]) << 1u)) + ((_e245[10] * _e244[4]) << 1u)) + ((_e245[11] * _e244[3]) << 1u)) + ((_e245[12] * _e244[2]) << 1u)) + ((_e245[13] * _e244[1]) << 1u)) + _e222[1]);
                                                                                    let _e711 = ((((((((((((((((_e638 + 2147483648u) >> 13u) - 262144u) + (_e422 * _e461)) + (_e426 * _e459)) + (_e430 * _e457)) + (_e434 * _e455)) + (_e438 * _e451)) + (_e442 * _e447)) + (_e446 * _e443)) + (_e450 * _e439)) + (_e454 * _e435)) + (_e456 * _e431)) + (_e458 * _e427)) + (_e460 * _e423)) + _e203[2]);
                                                                                    let _e748 = ((((((((((((((((_e678 + 2147483648u) >> 13u) - 262144u) + ((_e245[2] * _e244[13]) << 1u)) + ((_e245[3] * _e244[12]) << 1u)) + ((_e245[4] * _e244[11]) << 1u)) + ((_e245[5] * _e244[10]) << 1u)) + ((_e245[6] * _e244[9]) << 1u)) + ((_e245[7] * _e244[8]) << 1u)) + ((_e245[8] * _e244[7]) << 1u)) + ((_e245[9] * _e244[6]) << 1u)) + ((_e245[10] * _e244[5]) << 1u)) + ((_e245[11] * _e244[4]) << 1u)) + ((_e245[12] * _e244[3]) << 1u)) + ((_e245[13] * _e244[2]) << 1u)) + _e222[2]);
                                                                                    let _e779 = (((((((((((((((_e711 + 2147483648u) >> 13u) - 262144u) + (_e426 * _e461)) + (_e430 * _e459)) + (_e434 * _e457)) + (_e438 * _e455)) + (_e442 * _e451)) + (_e446 * _e447)) + (_e450 * _e443)) + (_e454 * _e439)) + (_e456 * _e435)) + (_e458 * _e431)) + (_e460 * _e427)) + _e203[3]);
                                                                                    let _e813 = (((((((((((((((_e748 + 2147483648u) >> 13u) - 262144u) + ((_e245[3] * _e244[13]) << 1u)) + ((_e245[4] * _e244[12]) << 1u)) + ((_e245[5] * _e244[11]) << 1u)) + ((_e245[6] * _e244[10]) << 1u)) + ((_e245[7] * _e244[9]) << 1u)) + ((_e245[8] * _e244[8]) << 1u)) + ((_e245[9] * _e244[7]) << 1u)) + ((_e245[10] * _e244[6]) << 1u)) + ((_e245[11] * _e244[5]) << 1u)) + ((_e245[12] * _e244[4]) << 1u)) + ((_e245[13] * _e244[3]) << 1u)) + _e222[3]);
                                                                                    let _e842 = ((((((((((((((_e779 + 2147483648u) >> 13u) - 262144u) + (_e430 * _e461)) + (_e434 * _e459)) + (_e438 * _e457)) + (_e442 * _e455)) + (_e446 * _e451)) + (_e450 * _e447)) + (_e454 * _e443)) + (_e456 * _e439)) + (_e458 * _e435)) + (_e460 * _e431)) + _e203[4]);
                                                                                    let _e873 = ((((((((((((((_e813 + 2147483648u) >> 13u) - 262144u) + ((_e245[4] * _e244[13]) << 1u)) + ((_e245[5] * _e244[12]) << 1u)) + ((_e245[6] * _e244[11]) << 1u)) + ((_e245[7] * _e244[10]) << 1u)) + ((_e245[8] * _e244[9]) << 1u)) + ((_e245[9] * _e244[8]) << 1u)) + ((_e245[10] * _e244[7]) << 1u)) + ((_e245[11] * _e244[6]) << 1u)) + ((_e245[12] * _e244[5]) << 1u)) + ((_e245[13] * _e244[4]) << 1u)) + _e222[4]);
                                                                                    let _e900 = (((((((((((((_e842 + 2147483648u) >> 13u) - 262144u) + (_e434 * _e461)) + (_e438 * _e459)) + (_e442 * _e457)) + (_e446 * _e455)) + (_e450 * _e451)) + (_e454 * _e447)) + (_e456 * _e443)) + (_e458 * _e439)) + (_e460 * _e435)) + _e203[5]);
                                                                                    let _e928 = (((((((((((((_e873 + 2147483648u) >> 13u) - 262144u) + ((_e245[5] * _e244[13]) << 1u)) + ((_e245[6] * _e244[12]) << 1u)) + ((_e245[7] * _e244[11]) << 1u)) + ((_e245[8] * _e244[10]) << 1u)) + ((_e245[9] * _e244[9]) << 1u)) + ((_e245[10] * _e244[8]) << 1u)) + ((_e245[11] * _e244[7]) << 1u)) + ((_e245[12] * _e244[6]) << 1u)) + ((_e245[13] * _e244[5]) << 1u)) + _e222[5]);
                                                                                    let _e953 = ((((((((((((_e900 + 2147483648u) >> 13u) - 262144u) + (_e438 * _e461)) + (_e442 * _e459)) + (_e446 * _e457)) + (_e450 * _e455)) + (_e454 * _e451)) + (_e456 * _e447)) + (_e458 * _e443)) + (_e460 * _e439)) + _e203[6]);
                                                                                    let _e978 = ((((((((((((_e928 + 2147483648u) >> 13u) - 262144u) + ((_e245[6] * _e244[13]) << 1u)) + ((_e245[7] * _e244[12]) << 1u)) + ((_e245[8] * _e244[11]) << 1u)) + ((_e245[9] * _e244[10]) << 1u)) + ((_e245[10] * _e244[9]) << 1u)) + ((_e245[11] * _e244[8]) << 1u)) + ((_e245[12] * _e244[7]) << 1u)) + ((_e245[13] * _e244[6]) << 1u)) + _e222[6]);
                                                                                    let _e1001 = (((((((((((_e953 + 2147483648u) >> 13u) - 262144u) + (_e442 * _e461)) + (_e446 * _e459)) + (_e450 * _e457)) + (_e454 * _e455)) + (_e456 * _e451)) + (_e458 * _e447)) + (_e460 * _e443)) + _e203[7]);
                                                                                    let _e1023 = (((((((((((_e978 + 2147483648u) >> 13u) - 262144u) + ((_e245[7] * _e244[13]) << 1u)) + ((_e245[8] * _e244[12]) << 1u)) + ((_e245[9] * _e244[11]) << 1u)) + ((_e245[10] * _e244[10]) << 1u)) + ((_e245[11] * _e244[9]) << 1u)) + ((_e245[12] * _e244[8]) << 1u)) + ((_e245[13] * _e244[7]) << 1u)) + _e222[7]);
                                                                                    let _e1044 = ((((((((((_e1001 + 2147483648u) >> 13u) - 262144u) + (_e446 * _e461)) + (_e450 * _e459)) + (_e454 * _e457)) + (_e456 * _e455)) + (_e458 * _e451)) + (_e460 * _e447)) + _e203[8]);
                                                                                    let _e1063 = ((((((((((_e1023 + 2147483648u) >> 13u) - 262144u) + ((_e245[8] * _e244[13]) << 1u)) + ((_e245[9] * _e244[12]) << 1u)) + ((_e245[10] * _e244[11]) << 1u)) + ((_e245[11] * _e244[10]) << 1u)) + ((_e245[12] * _e244[9]) << 1u)) + ((_e245[13] * _e244[8]) << 1u)) + _e222[8]);
                                                                                    let _e1082 = (((((((((_e1044 + 2147483648u) >> 13u) - 262144u) + (_e450 * _e461)) + (_e454 * _e459)) + (_e456 * _e457)) + (_e458 * _e455)) + (_e460 * _e451)) + _e203[9]);
                                                                                    let _e1098 = (((((((((_e1063 + 2147483648u) >> 13u) - 262144u) + ((_e245[9] * _e244[13]) << 1u)) + ((_e245[10] * _e244[12]) << 1u)) + ((_e245[11] * _e244[11]) << 1u)) + ((_e245[12] * _e244[10]) << 1u)) + ((_e245[13] * _e244[9]) << 1u)) + _e222[9]);
                                                                                    let _e1115 = ((((((((_e1082 + 2147483648u) >> 13u) - 262144u) + (_e454 * _e461)) + (_e456 * _e459)) + (_e458 * _e457)) + (_e460 * _e455)) + _e203[10]);
                                                                                    let _e1128 = ((((((((_e1098 + 2147483648u) >> 13u) - 262144u) + ((_e245[10] * _e244[13]) << 1u)) + ((_e245[11] * _e244[12]) << 1u)) + ((_e245[12] * _e244[11]) << 1u)) + ((_e245[13] * _e244[10]) << 1u)) + _e222[10]);
                                                                                    let _e1143 = (((((((_e1115 + 2147483648u) >> 13u) - 262144u) + (_e456 * _e461)) + (_e458 * _e459)) + (_e460 * _e457)) + _e203[11]);
                                                                                    let _e1153 = (((((((_e1128 + 2147483648u) >> 13u) - 262144u) + ((_e245[11] * _e244[13]) << 1u)) + ((_e245[12] * _e244[12]) << 1u)) + ((_e245[13] * _e244[11]) << 1u)) + _e222[11]);
                                                                                    let _e1166 = ((((((_e1143 + 2147483648u) >> 13u) - 262144u) + (_e458 * _e461)) + (_e460 * _e459)) + _e203[12]);
                                                                                    let _e1173 = ((((((_e1153 + 2147483648u) >> 13u) - 262144u) + ((_e245[12] * _e244[13]) << 1u)) + ((_e245[13] * _e244[12]) << 1u)) + _e222[12]);
                                                                                    local_80 = _e410;
                                                                                    local_81 = _e411;
                                                                                    local_82 = array<u32, 14>((_e603 & 8191u), (_e678 & 8191u), (_e748 & 8191u), (_e813 & 8191u), (_e873 & 8191u), (_e928 & 8191u), (_e978 & 8191u), (_e1023 & 8191u), (_e1063 & 8191u), (_e1098 & 8191u), (_e1128 & 8191u), (_e1153 & 8191u), (_e1173 & 8191u), (((((_e1173 + 2147483648u) >> 13u) - 262144u) + ((_e245[13] * _e244[13]) << 1u)) + _e222[13]));
                                                                                    local_83 = array<u32, 14>((_e560 & 8191u), (_e638 & 8191u), (_e711 & 8191u), (_e779 & 8191u), (_e842 & 8191u), (_e900 & 8191u), (_e953 & 8191u), (_e1001 & 8191u), (_e1044 & 8191u), (_e1082 & 8191u), (_e1115 & 8191u), (_e1143 & 8191u), (_e1166 & 8191u), (((((_e1166 + 2147483648u) >> 13u) - 262144u) + (_e460 * _e461)) + _e203[13]));
                                                                                    local_84 = (_e246 + 1u);
                                                                                    continue;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        local_94 = 54u;
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                        let _e1279 = local_94;
                                        if (_e1279 == 7u) {
                                        } else {
                                            let _e1271 = local_94;
                                            if (_e1271 == 143u) {
                                                let _e1273 = (*fault_status_9);
                                                if (_e1273 == 0u) {
                                                    (*fault_status_9) = 17u;
                                                }
                                                return u32();
                                            } else {
                                                let _e1207 = local_94;
                                                if (_e1207 == 54u) {
                                                    let _e1209 = local_89;
                                                    let _e1211 = local_90;
                                                    let _e1212 = local_89;
                                                    let _e1213 = select((0u - _e1209), _e1212, _e1211);
                                                    let _e1214 = local_91;
                                                    let _e1216 = local_92;
                                                    let _e1217 = local_91;
                                                    let _e1218 = select((0u - _e1214), _e1217, _e1216);
                                                    let _e1219 = (_e1213 & 65535u);
                                                    let _e1220 = (_e1213 >> 16u);
                                                    let _e1222 = (_e1219 * _e1220);
                                                    let _e1225 = (_e1222 & 65535u);
                                                    let _e1228 = (_e1222 >> 16u);
                                                    let _e1232 = ((((_e1220 * _e1220) + _e1228) + _e1228) + (((((_e1219 * _e1219) >> 16u) + _e1225) + _e1225) >> 16u));
                                                    let _e1233 = (_e1218 & 65535u);
                                                    let _e1234 = (_e1218 >> 16u);
                                                    let _e1236 = (_e1233 * _e1234);
                                                    let _e1239 = (_e1236 & 65535u);
                                                    let _e1242 = (_e1236 >> 16u);
                                                    let _e1247 = (_e1232 + ((((_e1234 * _e1234) + _e1242) + _e1242) + (((((_e1233 * _e1233) >> 16u) + _e1239) + _e1239) >> 16u)));
                                                    if (_e1247 < _e1232) {
                                                        let _e1249 = (*fault_status_9);
                                                        if (_e1249 == 0u) {
                                                            (*fault_status_9) = 17u;
                                                        }
                                                        return u32();
                                                    } else {
                                                        let _e1255 = (_e1247 >> 6u);
                                                        if (_e1255 > 65536u) {
                                                            if (_e1255 == 0u) {
                                                                let _e1260 = (*fault_status_9);
                                                                if (_e1260 == 0u) {
                                                                    (*fault_status_9) = 18u;
                                                                }
                                                                return u32();
                                                            }
                                                            local_85 = (4294967295u / _e1255);
                                                        } else {
                                                            local_85 = 65535u;
                                                        }
                                                        let _e1266 = local_85;
                                                        let _e1267 = local_88;
                                                        local_78 = ((_e1267 << 16u) | _e1266);
                                                    }
                                                } else {
                                                    let _e1199 = local_94;
                                                    if (_e1199 == 84u) {
                                                        let _e1201 = (*fault_status_9);
                                                        if (_e1201 == 0u) {
                                                            (*fault_status_9) = 17u;
                                                        }
                                                        return u32();
                                                    } else {
                                                        let _e1193 = (*fault_status_9);
                                                        if (_e1193 == 0u) {
                                                            (*fault_status_9) = 1u;
                                                        }
                                                        return u32();
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        local_78 = 4294967295u;
                                    }
                                } else {
                                    local_78 = 4294967295u;
                                }
                                let _e1281 = local_78;
                                return _e1281;
                            }
                        }
                    }
                    let _e1282 = (*fault_status_9);
                    if (_e1282 == 0u) {
                        (*fault_status_9) = 1u;
                    }
                    return u32();
                }
            }
            let _e1287 = (*fault_status_9);
            if (_e1287 == 0u) {
                (*fault_status_9) = 1u;
            }
            return u32();
        }
    }
    let _e1292 = (*fault_status_9);
    if (_e1292 == 0u) {
        (*fault_status_9) = 1u;
    }
    return u32();
}

fn orbit_child_body(param_45: u32, param_46: u32, param_47: u32, param_48: u32, param_49: u32, param_50: u32, param_51: u32, param_52: u32, param_53: u32, param_54: u32, param_55: u32, param_56: u32, param_57: u32, param_58: u32, fault_status_10: ptr<function, u32>) -> u32 {
    var local_95: u32;

    let _e17 = (param_45 & 2147483647u);
    if (param_48 == 0u) {
    } else {
        if (param_48 > 2048u) {
        } else {
            if (param_47 == 0u) {
            } else {
                if (param_47 < param_48) {
                    if (param_46 < (param_47 * param_47)) {
                        if (param_48 == 0u) {
                            let _e29 = (*fault_status_10);
                            if (_e29 == 0u) {
                                (*fault_status_10) = 18u;
                            }
                            return u32();
                        }
                        let _e35 = (param_48 - param_47);
                        if ((_e17 % param_48) > _e35) {
                        } else {
                            if (param_48 == 0u) {
                                let _e39 = (*fault_status_10);
                                if (_e39 == 0u) {
                                    (*fault_status_10) = 18u;
                                }
                                return u32();
                            }
                            if ((_e17 / param_48) > _e35) {
                            } else {
                                if ((param_45 >> 31u) == 0u) {
                                    if (param_47 == 0u) {
                                        let _e52 = (*fault_status_10);
                                        if (_e52 == 0u) {
                                            (*fault_status_10) = 18u;
                                        }
                                        return u32();
                                    }
                                    let _e57 = (param_46 / param_47);
                                    if (_e57 > (4294967295u / max(param_48, 1u))) {
                                    } else {
                                        let _e64 = (_e17 + (_e57 * param_48));
                                        if (_e64 < _e17) {
                                        } else {
                                            if (param_47 == 0u) {
                                                let _e68 = (*fault_status_10);
                                                if (_e68 == 0u) {
                                                    (*fault_status_10) = 18u;
                                                }
                                                return u32();
                                            }
                                            let _e74 = (_e64 + (param_46 % param_47));
                                            if (_e74 < _e64) {
                                            } else {
                                                let _e76 = grid_sample_g52e1_body(_e74, param_48, param_49, param_50, param_51, param_52, param_53, param_54, param_55, param_56, param_57, param_58, fault_status_10);
                                                let _e77 = (*fault_status_10);
                                                if (_e77 != 0u) {
                                                    return u32();
                                                }
                                                if (_e76 == 4294967295u) {
                                                    let _e83 = grid_repair_body(_e74, param_48, param_49, param_50, param_51, param_52, param_53, param_54, param_55, param_56, param_57, param_58, fault_status_10);
                                                    let _e84 = (*fault_status_10);
                                                    if (_e84 != 0u) {
                                                        return u32();
                                                    }
                                                    local_95 = _e83;
                                                } else {
                                                    local_95 = _e76;
                                                }
                                                let _e88 = local_95;
                                                return _e88;
                                            }
                                        }
                                    }
                                    let _e89 = (*fault_status_10);
                                    if (_e89 == 0u) {
                                        (*fault_status_10) = 17u;
                                    }
                                    return u32();
                                } else {
                                    return 0u;
                                }
                            }
                        }
                    }
                    let _e95 = (*fault_status_10);
                    if (_e95 == 0u) {
                        (*fault_status_10) = 1u;
                    }
                    return u32();
                }
            }
        }
    }
    let _e100 = (*fault_status_10);
    if (_e100 == 0u) {
        (*fault_status_10) = 1u;
    }
    return u32();
}

@compute @workgroup_size(16, 1, 1) 
fn orbit_child(@builtin(global_invocation_id) invocation: vec3<u32>) {
    var fault_status: u32;

    let _e6 = (invocation.x / 16u);
    if (_e6 >= arrayLength((&checked_inputs))) {
        return;
    }
    if (invocation.x >= arrayLength((&checked_outputs))) {
        return;
    }
    if (invocation.x >= arrayLength((&checked_status))) {
        return;
    }
    if (_e6 >= arrayLength((&producer_status))) {
        return;
    }
    let _e20 = producer_status[_e6];
    if (_e20 != 0u) {
        checked_status[invocation.x] = _e20;
        return;
    }
    let _e24 = checked_inputs[_e6];
    let _e27 = checked_params[0];
    let _e29 = checked_params[1];
    let _e31 = checked_params[2];
    let _e33 = checked_params[3];
    let _e35 = checked_params[4];
    let _e37 = checked_params[5];
    let _e39 = checked_params[6];
    let _e41 = checked_params[7];
    let _e43 = checked_params[8];
    let _e45 = checked_params[9];
    let _e47 = checked_params[10];
    let _e49 = checked_params[11];
    fault_status = 0u;
    let _e52 = orbit_child_body(_e24, (invocation.x % 16u), _e27, _e29, _e31, _e33, _e35, _e37, _e39, _e41, _e43, _e45, _e47, _e49, (&fault_status));
    let _e53 = fault_status;
    if (_e53 != 0u) {
        checked_status[invocation.x] = _e53;
        return;
    } else {
        checked_outputs[invocation.x] = _e52;
        checked_status[invocation.x] = 0u;
    }
}
