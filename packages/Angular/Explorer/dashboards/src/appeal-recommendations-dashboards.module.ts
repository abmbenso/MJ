import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import {
  MJButtonDirective, MJPageHeaderComponent, MJPageLayoutComponent, MJPageBodyComponent, MJPageSearchComponent,
  MJStatBadgeComponent, MJRefreshButtonComponent, MJAlertComponent, MJDropdownComponent, MjSlidePanelComponent,
} from '@memberjunction/ng-ui-components';
import { SharedGenericModule } from '@memberjunction/ng-shared-generic';
import { ExportServiceModule } from '@memberjunction/ng-export-service';
import { AppealReasoningComponent } from './PropertySearch/appeal-reasoning.component';
import { AppealRecommendationsGridComponent } from './AppealRecommendations/appeal-recommendations-grid.component';
import { AppealRecommendationsDashboardComponent } from './AppealRecommendations/appeal-recommendations-dashboard.component';

/**
 * AppealRecommendationsDashboardsModule — the Indiana Property Tax Expert's appeal work list: one row per property the
 * appeal recommendation decided, multi-parcel sites rolled up, with the reasoning and the practitioner's note.
 */
@NgModule({
  declarations: [AppealRecommendationsDashboardComponent],
  imports: [
    CommonModule, FormsModule, MJButtonDirective, MJPageHeaderComponent, MJPageLayoutComponent, MJPageBodyComponent, MJPageSearchComponent,
    MJStatBadgeComponent, MJRefreshButtonComponent, MJAlertComponent, MJDropdownComponent, MjSlidePanelComponent,
    SharedGenericModule, ExportServiceModule, AppealReasoningComponent, AppealRecommendationsGridComponent,
  ],
  exports: [AppealRecommendationsDashboardComponent],
})
export class AppealRecommendationsDashboardsModule {}
