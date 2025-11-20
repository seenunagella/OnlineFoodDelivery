import java.util.List;

import com.tap.DAOImp.MenuDAOImpl;
import com.tap.Model.Menu;

public class Demo {

	public static void main(String[] args) {
		 MenuDAOImpl menu = new MenuDAOImpl();
		 
		 List<Menu> items = menu.getHighRatingMenu();
		 for(Menu item:items)
		 {
			 System.out.println(item);
		 }

	}

}
