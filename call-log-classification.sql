-- Sample Call Log Transcription Data for MiracleCorp
-- 20 prospect customer calls with sales reps

USE SCHEMA AI_DEMO.PUBLIC;

-- Create table if it doesn't exist
CREATE OR REPLACE TEMP TABLE call_logs (
    call_id VARCHAR(50),
    prospect_company VARCHAR(100),
    sales_rep VARCHAR(50),
    transcription TEXT,
    call_date DATE
);

-- Create Sales Opportunities table
CREATE OR REPLACE TEMP TABLE sales_opportunities (
    opportunity_id VARCHAR(50),
    prospect_company VARCHAR(100),
    product VARCHAR(50),
    opp_description VARCHAR(500)
);

CREATE OR REPLACE TEMP TABLE call_logs_to_opportunities (
    call_id VARCHAR(50),
    opportunity_id VARCHAR(50)
);

-- Insert sample call log data
-- Ten example prospects, 2 calls each for different products
INSERT INTO call_logs (call_id, prospect_company, sales_rep, transcription, call_date) VALUES
('CALL-001', 'TechFlow Industries', 'Sarah Johnson', 
 'Rep: "Our MiracleRevenue solution has helped companies increase their enterprise revenue by an average of 23% within the first year through advanced analytics and automation." 
 Prospect: "That sounds impressive, but we''ve tried revenue optimization tools before with mixed results - what makes yours different?" 
 Rep: "I''d love to show you a personalized demo using your industry data - would next Tuesday at 2 PM work for a 30-minute session?"', 
 '2025-07-20'),

('CALL-002', 'TechFlow Industries', 'Mike Chen', 
 'Rep: "MiracleSavings can reduce your operational costs by up to 18% by identifying inefficiencies and automating cost-heavy processes across your enterprise." 
 Prospect: "Cost reduction is definitely a priority for us, especially with our cloud infrastructure and development operations - can you show me specific examples?" 
 Rep: "Absolutely, let me schedule a consultation where we can analyze your current cost structure and show you potential savings opportunities."', 
 '2025-07-21'),

('CALL-003', 'DataDriven Solutions', 'Emily Rodriguez', 
 'Rep: "MiracleRiskReducer helps enterprises minimize operational and compliance risks by providing real-time monitoring and predictive risk analytics." 
 Prospect: "Risk management is crucial for our business, but we need something that integrates well with our existing compliance framework." 
 Rep: "I understand completely - would you be available for a technical deep-dive next week where our integration specialist can walk through the compatibility options?"', 
 '2025-07-19'),

('CALL-004', 'DataDriven Solutions', 'David Thompson', 
 'Rep: "With MiracleRevenue, retail companies like yours have seen revenue increases of 15-30% through better customer insights and personalized marketing automation." 
 Prospect: "We''re always looking for ways to boost sales, but our marketing team is already stretched thin - how complex is the implementation?" 
 Rep: "Great question - our implementation team handles the heavy lifting, and I can connect you with them for a quick feasibility assessment this week."', 
 '2025-07-22'),

('CALL-005', 'FinanceFirst Bank', 'Lisa Wang', 
 'Rep: "MiracleRiskReducer is specifically designed for financial institutions to reduce regulatory compliance risks and identify potential fraud patterns before they impact your business." 
 Prospect: "Compliance is our biggest headache right now, and any solution that can help us stay ahead of regulations would be valuable." 
 Rep: "Perfect - I''d like to arrange a meeting with our compliance specialist who can show you exactly how we''ve helped other banks streamline their regulatory processes."', 
 '2025-07-18'),

('CALL-006', 'FinanceFirst Bank', 'James Miller', 
 'Rep: "Our MiracleSavings platform optimizes supply chain operations and can reduce logistics costs by 12-20% through intelligent routing and inventory management." 
 Prospect: "Operational efficiency is critical for us, especially with rising compliance costs and back-office processing - do you have case studies from other financial institutions?" 
 Rep: "Absolutely, I have several relevant case studies I can share, and I''d love to schedule a call next week to discuss how we can apply these strategies to your specific banking operations."', 
 '2025-07-23'),

('CALL-007', 'HealthSystem Partners', 'Rachel Green', 
 'Rep: "MiracleRiskReducer helps healthcare organizations reduce patient safety risks and ensure compliance with healthcare regulations while improving operational efficiency." 
 Prospect: "Patient safety is our top priority, and we''re always looking for better ways to identify and mitigate risks before they become issues." 
 Rep: "I''d love to show you our healthcare dashboard in action - could we set up a brief demo for later this week to see how it could work in your environment?"', 
 '2025-07-21'),

('CALL-008', 'HealthSystem Partners', 'Tom Anderson', 
 'Rep: "MiracleRevenue can help energy companies like yours increase revenue streams by 25% through predictive maintenance scheduling and optimized energy distribution." 
 Prospect: "Revenue optimization is something we''ve been considering, especially with changing healthcare reimbursement models - we need to see concrete ROI projections before making any decisions." 
 Rep: "I completely understand - let me prepare a customized ROI analysis based on your current healthcare operations and we can review it together next Monday."', 
 '2025-07-20'),

('CALL-009', 'AutoParts Direct', 'Nicole Brown', 
 'Rep: "MiracleSavings helps automotive companies reduce inventory carrying costs by 22% and streamline procurement processes through intelligent demand forecasting." 
 Prospect: "Inventory management is definitely one of our pain points, especially with fluctuating demand patterns in the auto industry." 
 Rep: "That''s exactly what we specialize in - would you be interested in a pilot program where we can demonstrate savings potential with a subset of your inventory?"', 
 '2025-07-22'),

('CALL-010', 'AutoParts Direct', 'Kevin Lee', 
 'Rep: "MiracleRevenue is perfect for growing tech companies, helping increase recurring revenue by 35% through better customer retention and upselling automation." 
 Prospect: "Revenue optimization is definitely something we''re focusing on as we expand our product lines, and we need better insights into our customer purchasing patterns." 
 Rep: "I understand the automotive parts market dynamics - we have proven solutions for parts distributors, and I''d love to discuss a package that works for your current business model."', 
 '2025-07-19'),

('CALL-011', 'Insurance Partners LLC', 'Amanda Davis', 
 'Rep: "MiracleRiskReducer helps insurance companies reduce claim processing risks and identify fraudulent claims early, saving an average of 16% in claim payouts." 
 Prospect: "Fraud detection is a huge concern for us, and any technology that can help us catch fraudulent claims faster would be incredibly valuable." 
 Rep: "Excellent - I''d like to connect you with our fraud detection specialist who can show you real examples of how we''ve helped other insurers improve their detection rates."', 
 '2025-07-23'),

('CALL-012', 'Insurance Partners LLC', 'Ryan Wilson', 
 'Rep: "MiracleSavings can reduce construction project costs by 14% through better resource allocation, equipment optimization, and waste reduction analytics." 
 Prospect: "Cost management is our biggest challenge, especially with rising claims processing costs and the need to improve our operational efficiency." 
 Rep: "That''s exactly what we help with - would you be available for a consultation next week where we can see your current insurance operations and identify immediate savings opportunities?"', 
 '2025-07-18'),

('CALL-013', 'FoodService Enterprises', 'Maria Garcia', 
 'Rep: "MiracleRevenue helps restaurant chains increase revenue by 19% through dynamic pricing optimization and customer behavior analytics." 
 Prospect: "We''ve been struggling with pricing strategy across our different locations, and better customer insights would definitely help our marketing efforts." 
 Rep: "Perfect fit - I''d love to schedule a demonstration where we can analyze one of your locations and show you the revenue optimization opportunities."', 
 '2025-07-21'),

('CALL-014', 'FoodService Enterprises', 'Steven Clark', 
 'Rep: "MiracleRiskReducer is designed for pharmaceutical companies to reduce regulatory compliance risks and ensure drug safety protocols are consistently followed." 
 Prospect: "Food safety and regulatory compliance is absolutely critical in our industry, and we can''t afford any lapses in our health department protocols or documentation." 
 Rep: "I completely understand the stakes involved - let me arrange a meeting with our food service compliance expert who can walk through our FDA and health department compliant risk management framework."', 
 '2025-07-20'),

('CALL-015', 'AgriTech Solutions', 'Jennifer Martinez', 
 'Rep: "MiracleSavings helps agricultural companies reduce operational costs by 17% through optimized resource usage, equipment scheduling, and supply chain management." 
 Prospect: "With commodity price volatility, controlling our operational costs is more important than ever for maintaining profitability." 
 Rep: "That''s exactly why we developed our agricultural optimization module - would you be interested in a field demonstration where we can show cost savings in real farming operations?"', 
 '2025-07-22'),

('CALL-016', 'AgriTech Solutions', 'Chris Taylor', 
 'Rep: "MiracleRevenue can help streaming companies increase subscriber revenue by 28% through personalized content recommendations and churn prevention analytics." 
 Prospect: "Revenue optimization is our biggest challenge right now, especially with commodity price fluctuations and the need to maximize crop yields and farm profitability." 
 Rep: "We''ve helped several agricultural companies tackle this exact issue - I''d love to show you a case study and discuss how we can customize our approach for your specific farming operations and crop portfolio."', 
 '2025-07-19'),

('CALL-017', 'LegalServices Group', 'Patricia White', 
 'Rep: "MiracleRiskReducer helps law firms reduce malpractice risks and ensure compliance with legal ethics requirements through automated case monitoring and deadline management." 
 Prospect: "Risk management is essential in our practice, especially with complex cases that have multiple deadlines and compliance requirements." 
 Rep: "Absolutely - I''d like to arrange a consultation with our legal compliance specialist who can show you how we''ve helped other firms streamline their risk management processes."', 
 '2025-07-23'),

('CALL-018', 'LegalServices Group', 'Mark Johnson', 
 'Rep: "MiracleSavings optimizes cloud infrastructure costs and can reduce your cloud spending by 21% through intelligent resource allocation and usage monitoring." 
 Prospect: "Operational costs are growing faster than we anticipated, and we need better visibility into where we''re spending money on case management and legal research tools." 
 Rep: "That''s a common challenge for law firms - I''d love to do a free operational cost analysis for you and show exactly where the savings opportunities are in your current legal practice setup."', 
 '2025-07-18'),

('CALL-019', 'SportsFan Entertainment', 'Laura Evans', 
 'Rep: "MiracleRevenue helps entertainment companies increase revenue by 24% through dynamic ticket pricing, fan engagement analytics, and merchandise optimization." 
 Prospect: "Fan engagement and maximizing revenue per event are key priorities for us, especially in today''s competitive entertainment market." 
 Rep: "We''ve worked with several entertainment venues to solve exactly these challenges - would you be available for a presentation next week where I can show you specific examples and revenue projections?"', 
 '2025-07-21'),

('CALL-020', 'SportsFan Entertainment', 'Robert Kim', 
 'Rep: "MiracleRiskReducer helps educational institutions reduce safety risks and ensure compliance with educational regulations while protecting student data privacy." 
 Prospect: "Event safety and crowd management are our top concerns, and we need robust systems to ensure we''re meeting all safety and entertainment regulations." 
 Rep: "Those are critical areas we specialize in - I''d like to schedule a meeting with our entertainment compliance team who can demonstrate our event safety monitoring and crowd management features."', 
 '2025-07-22');

-- Insert sales opportunities generated from call_logs records
INSERT INTO sales_opportunities (opportunity_id, prospect_company, product, opp_description) VALUES 
('OPP-001', 'TechFlow Industries', 'MiracleRevenue', 'Opportunity to increase enterprise revenue through advanced analytics and automation for technology operations.'),
('OPP-002', 'TechFlow Industries', 'MiracleSavings', 'Opportunity to provide enterprise cost savings by optimizing cloud infrastructure and development processes.'),
('OPP-003', 'DataDriven Solutions', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk through real-time monitoring and predictive analytics for data operations.'),
('OPP-004', 'DataDriven Solutions', 'MiracleRevenue', 'Opportunity to increase enterprise revenue with enhanced customer insights and personalized marketing automation.'),
('OPP-005', 'FinanceFirst Bank', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk by reducing regulatory compliance risks and fraud detection for financial institutions.'),
('OPP-006', 'FinanceFirst Bank', 'MiracleSavings', 'Opportunity to provide enterprise cost savings through optimized back-office processing and compliance operations.'),
('OPP-007', 'HealthSystem Partners', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk by improving patient safety and healthcare regulatory compliance.'),
('OPP-008', 'HealthSystem Partners', 'MiracleRevenue', 'Opportunity to increase enterprise revenue through optimized healthcare reimbursement models and operational efficiency.'),
('OPP-009', 'AutoParts Direct', 'MiracleSavings', 'Opportunity to provide enterprise cost savings by reducing inventory carrying costs and streamlining procurement processes.'),
('OPP-010', 'AutoParts Direct', 'MiracleRevenue', 'Opportunity to increase enterprise revenue through better customer purchasing pattern insights and product line optimization.'),
('OPP-011', 'Insurance Partners LLC', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk by identifying fraudulent claims early and improving claim processing accuracy.'),
('OPP-012', 'Insurance Partners LLC', 'MiracleSavings', 'Opportunity to provide enterprise cost savings through reduced claims processing costs and operational efficiency improvements.'),
('OPP-013', 'FoodService Enterprises', 'MiracleRevenue', 'Opportunity to increase enterprise revenue through dynamic pricing optimization and customer behavior analytics for restaurants.'),
('OPP-014', 'FoodService Enterprises', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk by ensuring food safety compliance and health department protocol adherence.'),
('OPP-015', 'AgriTech Solutions', 'MiracleSavings', 'Opportunity to provide enterprise cost savings through optimized resource usage and agricultural supply chain management.'),
('OPP-016', 'AgriTech Solutions', 'MiracleRevenue', 'Opportunity to increase enterprise revenue by maximizing crop yields and farm profitability optimization.'),
('OPP-017', 'LegalServices Group', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk through malpractice risk reduction and legal ethics compliance monitoring.'),
('OPP-018', 'LegalServices Group', 'MiracleSavings', 'Opportunity to provide enterprise cost savings by optimizing case management and legal research tool expenses.'),
('OPP-019', 'SportsFan Entertainment', 'MiracleRevenue', 'Opportunity to increase enterprise revenue through dynamic ticket pricing and fan engagement analytics.'),
('OPP-020', 'SportsFan Entertainment', 'MiracleRiskReducer', 'Opportunity to decrease enterprise risk by improving event safety monitoring and crowd management compliance.');

-- Query to view all call logs
SELECT * FROM call_logs ORDER BY call_id ;

-- Query to view all sales opportunities
SELECT * FROM sales_opportunities ORDER BY opportunity_id;

-- Run AI Classification to match call logs to sales opportunities
-- In this example there are two opportunities to consider for each call log, only one opportunity is correct
INSERT INTO call_logs_to_opportunities (call_id, opportunity_id)
WITH PREP AS (SELECT prospect_company, OPPORTUNITY_ID AS "label", 'Opportunity to sell' || PRODUCT AS "description" FROM sales_opportunities)
   , CATS AS (SELECT prospect_company,ARRAY_AGG(OBJECT_CONSTRUCT(* EXCLUDE prospect_company)) AS OPP_CAT FROM PREP GROUP BY ALL)
   , RUN_CLASS AS (
        select t1.*
            , snowflake.cortex.CLASSIFY_TEXT(
                -- INPUT TEXT (concat several fields into a string)
                concat_ws(' '
                    ,'Prospect:', t1.prospect_company
                    ,'Transcription:', t1.transcription
                    )
                
                --CATEGORIES (Array that represents 2-500 categories)
                , CATS.OPP_CAT
                
                --OPTIONS (A short explanation of the text classification task)
                , {'task_description': 'We are a B2B SAAS company. Return a classification that identifies the Opportunity for a given sales call transcription.'}
            
            ) as classification_output_raw
            , trim(classification_output_raw:label, '"') as classification_output    
        from call_logs t1
        join CATS on t1.prospect_company = CATS.prospect_company
   )
SELECT call_id, classification_output FROM RUN_CLASS
;

-- Query to view all sales call to opportunity matches
-- Notice we had 100% match for all calls (CALL-001 should match to OPP-001, etc)
SELECT * FROM call_logs_to_opportunities ORDER BY opportunity_id;




-- ********************************************************************************
-- NOW WHAT IF WE HAVE CALLS THAT DO NOT MATCH ANY SALES OPPORTUNITY?
-- ********************************************************************************



-- Insert sample call logs that do NOT have a corresponding sales opportunity
--DELETE FROM call_logs WHERE call_id IN ('CALL-021', 'CALL-022'); -- Clear previous entries for these calls
INSERT INTO call_logs (call_id, prospect_company, sales_rep, transcription, call_date) VALUES
('CALL-021', 'TechFlow Industries', 'Mike Chen', 
 'Rep: "MiracleRiskReducer provides comprehensive risk management for tech companies, helping identify security vulnerabilities and compliance gaps before they become costly issues." 
 Prospect: "Risk management is critical for us, especially with our rapid growth and increasing regulatory requirements in our industry." 
 Rep: "Absolutely - I understand the compliance challenges facing growing tech companies, and I''d like to schedule a risk assessment demo to show how we can help you stay ahead of potential issues."', 
 '2025-07-24'),
 ('CALL-022', 'DataDriven Solutions', 'Jennifer Martinez', 
 'Rep: "MiracleSavings can help data companies like yours reduce operational costs by 30% through optimized data processing workflows and automated analytics infrastructure management." 
 Prospect: "Cost optimization is definitely important for us, especially with our growing data processing needs and cloud infrastructure expenses." 
 Rep: "That''s exactly what we specialize in for data-driven companies - I''d love to schedule a cost analysis session to show you the potential savings in your current data operations."', 
 '2025-07-24');

-- DELETE FROM call_logs_to_opportunities where call_id in ('CALL-021', 'CALL-022');
INSERT INTO call_logs_to_opportunities (call_id, opportunity_id)
WITH PREP AS (SELECT prospect_company, OPPORTUNITY_ID as "label", PRODUCT || ': ' ||  OPP_DESCRIPTION AS "description" FROM sales_opportunities
                UNION ALL
              -- The wording used in the description is important! "Not clear: Default label used when..."
              SELECT DISTINCT prospect_company, 'OPP-000' AS label, 'Not clear: Default label used when transcription does not clearly correspond to an existing product.' AS description FROM sales_opportunities
            )
   , CATS AS (SELECT prospect_company,ARRAY_AGG(OBJECT_CONSTRUCT(* EXCLUDE prospect_company)) AS OPP_CAT FROM PREP GROUP BY ALL)   
   , RUN_CLASS AS (
        select t1.*, CATS.OPP_CAT
            -- UPDATED to the AI_CLASSIFY function which allows us to provide an example of the placeholder opportunity and improve classification accuracy
            , snowflake.cortex.AI_CLASSIFY(
                -- INPUT TEXT (concat several fields into a string)
                concat_ws(' '
                    ,'Prospect:', t1.prospect_company
                    ,'Transcription:', t1.transcription
                    )
                
                --CATEGORIES (Array that represents 2-100 categories)
                , CATS.OPP_CAT
                
                --OPTIONS (A short explanation of the text classification task)
                -- UPDATED to mention the placeholder opportunity specific label name.
                , { 'task_description': 'Identifies the Opportunity for a given sales call transcription. If a product is not clearly mentioned or inferred, use the placeholder label "OPP-000".'
                    ,'output_mode': 'single'
                    -- UPDATED to exclude an example; very helpful in improving accuracy around the Unknown/Not Clear classifications.            
                    , 'examples': [
                        {
                            'input': 'Rep: "MiracleSavings can help data companies like yours reduce operational costs by 30% through optimized data processing workflows and automated analytics infrastructure management." 
                                        Prospect: "Cost optimization is definitely important for us, especially with our growing data processing needs and cloud infrastructure expenses." 
                                        Rep: "That''s exactly what we specialize in for data-driven companies - I''d love to schedule a cost analysis session to show you the potential savings in your current data operations."',
                            'labels': ['OPP-000'],
                            'explanation': 'The text mentions MiracleSavings and reducing costs but none of the provided labels match this specific product. Therefore, the placeholder label "OPP-000" is used.'
                        }
                    ]
                }
            
            ) as classification_output_raw
            , ARRAY_TO_STRING(classification_output_raw:labels, '') as classification_output    
        from call_logs t1
        join CATS on t1.prospect_company = CATS.prospect_company
        where t1.call_id in ('CALL-021', 'CALL-022') -- Example filter to run classification for specific calls
   )
--SELECT TRANSCRIPTION, OPP_CAT, CLASSIFICATION_OUTPUT FROM RUN_CLASS;
SELECT call_id, classification_output FROM RUN_CLASS
;

-- Query to view all the new opportunity matches
-- Notice how both were sent to the placeholder opportunity (OPP-000) for manual review/assignment
SELECT * FROM call_logs_to_opportunities where call_id in ('CALL-021', 'CALL-022');

-- Show Call log transcript to opportunity matches
SELECT cl.call_id, cl.transcription, clo.opportunity_id, so.product, so.opp_description
FROM call_logs_to_opportunities clo 
JOIN call_logs cl ON cl.call_id = clo.call_id
LEFT JOIN sales_opportunities so ON clo.opportunity_id = so.opportunity_id
ORDER BY cl.call_id, clo.opportunity_id;


-- ********************************************************************************
-- Clean-up
-- ********************************************************************************
/*/
DROP TABLE IF EXISTS call_logs;
DROP TABLE IF EXISTS sales_opportunities;
DROP TABLE IF EXISTS call_logs_to_opportunities;
*/