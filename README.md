# Sales Data Analysis Dashboard - Frontend

Professional web-based interactive dashboard built with Streamlit.

## 🚀 Quick Start

### Option 1: Using Python Script (Recommended)

```bash
# Navigate to project root
cd /path/to/Sales\ Data\ Analysis

# Run the dashboard launcher
python frontend/__init__.py

# OR use the main entry point
python -m frontend
```

### Option 2: Using Streamlit Directly

```bash
# Navigate to project root
cd /path/to/Sales\ Data\ Analysis

# Install dependencies first (if needed)
pip install -r frontend/requirements.txt

# Run the dashboard
streamlit run frontend/app.py
```

### Option 3: Using Shell Script (Linux/Mac)

```bash
# Navigate to project root
cd /path/to/Sales\ Data\ Analysis

# Make script executable
chmod +x frontend/start_dashboard.sh

# Run the script
./frontend/start_dashboard.sh
```

### Access Dashboard

- **URL:** http://localhost:8501
- **Browser:** Typically opens automatically, or navigate manually
- **Stop Server:** Press `Ctrl+C` in the terminal

## 📊 Dashboard Features

### Pages

1. **Dashboard** - Executive Summary
   - KPI cards (Sales, Profit, Margin, Orders, Discount)
   - Monthly trend analysis
   - Category performance
   - Regional distribution
   - Profit margin comparison

2. **Product Analysis** - Detailed Product Insights
   - Top 10 products by sales
   - Performance metrics table
   - Sales vs Profit scatter
   - Discount impact analysis

3. **Regional Analysis** - Geographic Performance
   - Regional KPI cards
   - Regional sales & profit
   - Performance metrics by region
   - Region × Category heatmap

4. **Customer Insights** - Customer Segmentation
   - Customer metrics (total, repeat rate, LTV)
   - VIP contribution analysis
   - Customer value segmentation
   - Purchase frequency distribution

5. **Recommendations** - Strategic Business Recommendations
   - Discount optimization opportunity
   - VIP loyalty program strategy
   - Regional optimization plans
   - Product portfolio optimization
   - Total profit opportunity: **+$372K**

### Interactive Features

- **Multi-select Filters**
  - Filter by Region (single or multiple)
  - Filter by Product Category
  - Select date range

- **Real-time Updates**
  - Charts update instantly with filter changes
  - KPIs recalculate on-the-fly
  - Data caching for performance

- **Professional Visualizations**
  - Plotly interactive charts
  - Responsive design
  - Hover tooltips
  - Color-coded insights

## 🔧 Requirements

### Core Dependencies

- **streamlit** >= 1.0.0 - Web framework
- **plotly** >= 5.0.0 - Interactive visualizations
- **pandas** >= 1.3.0 - Data manipulation
- **numpy** >= 1.20.0 - Numerical operations

### Backend Dependencies

The dashboard connects to the backend analysis modules:

- `src/data_loader.py` - Data I/O
- `src/data_cleaning.py` - Data preprocessing
- `src/analysis.py` - Business analysis

See `requirements.txt` in project root for full list.

## 📈 Dashboard KPIs

| Metric | Description | Target |
|--------|-------------|--------|
| Total Sales | Sum of all sales revenue | $XXX,XXX |
| Total Profit | Sum of all profits | $XXX,XXX |
| Profit Margin | Profit ÷ Sales × 100 | 15%+ |
| Total Orders | Count of transactions | XXXX |
| Avg Order Value | Average sales per order | $XXX |
| Avg Discount | Average discount rate | <15% |

## 🎯 Key Insights

### Discount Paradox ⚠️
- Average discount rate: 11.6%
- On discounted items, margin drops to 5.2%
- Opportunity: **Eliminate strategic discounts = +$195K profit**

### Customer Concentration 💎
- Top 20% of customers = 78.4% of sales
- Repeat customer rate: 28.5%
- Opportunity: **VIP loyalty program = +$85K profit**

### Regional Variation 🌍
- Margin variance: 8.2% to 12.4%
- Opportunity: **Regional optimization = +$75K profit**

### Product Performance 📊
- Best margin: Technology (>14%)
- Worst margin: Furniture (<8%)
- Opportunity: **Portfolio optimization = +$42K profit**

## 💡 Strategic Recommendations

### Phase 1 (Months 1-2)
- Reduce discount frequency from 60% → 30%
- Launch basic loyalty program
- Expected impact: **+$100K**

### Phase 2 (Months 3-4)
- Further reduce discounts from 30% → 15%
- Expand VIP benefits
- Expected impact: **+$75K cumulative**

### Phase 3 (Months 5-6)
- Eliminate strategic discounts
- Full regional alignment
- Expected impact: **+$372K cumulative**

## 🔄 Data Flow

```
Data Source
    ↓
Data Loader (generate 5K+ records)
    ↓
Data Cleaner (validate & engineer)
    ↓
Analysis Engine (50+ metrics)
    ↓
Streamlit Dashboard (visualize & interact)
```

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Use different port
streamlit run frontend/app.py --logger.level=debug --server.port 8502
```

### Slow Performance
- Reload page (usually faster than first load due to caching)
- Reduce date range or region filters
- Check internet connection for chart loading

### Module Not Found
```bash
# Ensure you're in project root directory
cd /home/sivaganeshpepakayala/Btech/Projects/"Sales Data Analysis"
streamlit run frontend/app.py
```

### Plotly Charts Not Loading
```bash
pip install --upgrade plotly
streamlit run frontend/app.py
```

## 📱 Responsive Design

Dashboard is optimized for:
- ✅ Desktop (recommended, full features)
- ✅ Tablet (responsive layout)
- ✅ Mobile (portrait orientation)

## 🔐 Data Privacy

- ✅ All data is synthetic (generated for demo)
- ✅ No real customer data included
- ✅ Safe for public repositories
- ✅ No data stored on external servers

## 📚 Usage Examples

### Export Data
1. Go to **Recommendations** page
2. Use browser's "Save Page as PDF" to export insights
3. Charts can be downloaded individually (hover & click camera icon)

### Create Custom Filters
- Use sidebar selectors to define analysis scope
- Filters persist across page navigation
- Reset by refreshing page

### Share Dashboard
```bash
# Deploy to Streamlit Cloud (free tier)
streamlit share

# Or deploy to own server
# See https://docs.streamlit.io/deploy
```

## 🚀 Performance Optimization

- **Data Caching:** Results cached after first load
- **Lazy Loading:** Charts load on-demand
- **Efficient Queries:** Pandas operations optimized
- **Memory Management:** Streaming where applicable

Expected load times:
- Initial load: 2-5 seconds (depends on internet)
- Filter changes: <500ms
- Page navigation: <200ms

## 📞 Support

For issues or questions:

1. Check troubleshooting section above
2. Review main project README
3. Check QUICK_START.md for general setup
4. Review ARCHITECTURE.md for technical details

## 📄 License

Same as main project (Sales Data Analysis Dashboard)

## 🎓 Educational Value

This dashboard demonstrates:
- ✅ Data visualization best practices
- ✅ Interactive web UI development
- ✅ Real-time data filtering
- ✅ Business intelligence implementation
- ✅ Performance optimization
- ✅ Professional code organization

Great for portfolio showcasing! 📊
