# 24074784 - Mahammad Bin Ali Shaik

# Filter only two categories for T-Test
comparison_data <- speedrun_data %>% filter(category %in% c("70 Star", "120 Star"))

# Performing Independent T-Test
t_test_result <- t.test(primary_time_seconds ~ category, data = comparison_data)
print(t_test_result)

# Hypothesis Conclusion
if(t_test_result$p.value < 0.05) {
  cat("\n Null Hypothesis Rejected as there is a significant difference in mean times between categories.")
} else {
  cat("\n Fail to Reject Null Hypothesis as there is no significant difference.")
}