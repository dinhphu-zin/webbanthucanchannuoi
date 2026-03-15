package data.dao;

import java.util.List;
import model.Voucher;

public interface VoucherDao {

    public Voucher findByCode(String code);
    public void decreaseQuantity(String code);
    public void insertVoucher(Voucher voucher);
    public List<Voucher> findAll();
    public void deleteVoucher(int id);
    public void updateVoucher(Voucher v);
}
