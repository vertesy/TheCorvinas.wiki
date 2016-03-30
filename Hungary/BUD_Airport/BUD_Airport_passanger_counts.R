# Budapest Airport Annual Passanger Counts

# source("/Users/abelvertesy/Github_repos/TheCorvinas.wiki/Hungary/BUD_Airport/BUD_Airport_passanger_counts.R")
setup_MarkdownReports(OutDir = "/Users/abelvertesy/Github_repos/TheCorvinas.wiki/Hungary/BUD_Airport", fname = "BUD_Airport_passanger_counts", append = F)

llprint("# Budapest Airport Annual Passanger Counts")
llprint("[source: ksh](statinfo.ksh.hu/Statinfo/haViewer.jsp)")

BudapestAirportPassangerCounts_Total = c( 8597137, 8443053, 8095367, 8190089, 8920653, 8504020, 8520880, 9155961, 10298963 )
BudapestAirportPassangerCounts_Arr = c( 4399156, 4287441, 4114626, 4122453, 4486933, 4284374, 4294764, 4610675, 5195866 )
BudapestAirportPassangerCounts_Dep = c( 4197981, 4155612, 3980741, 4067636, 4433720, 4219646, 4226116, 4545286, 5103097 )
names(BudapestAirportPassangerCounts_Total) = names(BudapestAirportPassangerCounts_Arr) = names(BudapestAirportPassangerCounts_Dep) = seq(2007,2015)


llprint("## How did passanger counts change in the past decade?")

llprint("### Timeline")
llprint("- Financial Crisis in 2008/09")
llprint("- Malev went default in 2012")


MalevGoesDefault = 2012
# wbarplot(BudapestAirportPassangerCounts_Total)
# wbarplot(BudapestAirportPassangerCounts_Arr)
llprint("### Pre-Crisis levels recovered by 2011")
wbarplot(BudapestAirportPassangerCounts_Dep, mdlink = T, hline = BudapestAirportPassangerCounts_Dep[1])

llprint("### Pre-Malev-Default levels recovered by 2014")
wbarplot(BudapestAirportPassangerCounts_Dep, mdlink = T, hline = BudapestAirportPassangerCounts_Dep["2011"], plotname = "BudapestAirportPassangerCounts_Dep_2")
MarkDown_Table_writer_NamedVector(BudapestAirportPassangerCounts_Dep)

pc15 = percentage_formatter(BudapestAirportPassangerCounts_Dep["2015"] / BudapestAirportPassangerCounts_Dep["2011"])
diff15 = BudapestAirportPassangerCounts_Dep["2015"] - BudapestAirportPassangerCounts_Dep["2011"]
llprint("### In 2015 the passanger count was",pc15,"of the peak year of 2012, which means",diff15,"more passangers.")

AnnualChange_in_passangers_at_BUD_counts = BudapestAirportPassangerCounts_Dep[-1]-BudapestAirportPassangerCounts_Dep[-l(BudapestAirportPassangerCounts_Dep)]
wbarplot(AnnualChange_in_passangers_at_BUD_counts, mdlink = T)
MarkDown_Table_writer_NamedVector(AnnualChange_in_passangers_at_BUD_counts)

AnnualChange_in_passangers_at_BUD_of_prev_year = iround(100*(BudapestAirportPassangerCounts_Dep[-1]/BudapestAirportPassangerCounts_Dep[-l(BudapestAirportPassangerCounts_Dep)]))
MarkDown_Table_writer_NamedVector(AnnualChange_in_passangers_at_BUD_of_prev_year)

