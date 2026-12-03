Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300605;
	b=dOnyOrENp3D0dtJ34mojx23I3MrseEwcFpGxsHx7nChbC5wpWbjA6a0/hK9mVgUtHx9i
	 whsNktbkH/J0HMgljU/qwpIHiD8h8UhCetBYE06VuM7JWJbiPhqGeTjoFApJSP6vJ7QGe
	 SUzULDrFyJAQ/wqHiZ4lDAQOKTp/VjjCst5TKYm7MF7BYSF4yZSjyonkbEbZjkk/Ucx3Y
	 1U7Mfq7h/ihrq4wNho60Sr7UI/khsQsFDrwmaOxAdFciE8squQsaYHxiihqUMaXU9tpTD
	 NM6mcRwLegamLs6BOH/bbic6OT8fU0VBhg0WQZ14bweTLhbYEep3HiRxXMh0ZhSWWFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300605;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
	b=EM3Pze8I4nj3pBaXQLT8zwg+hOjqjz6QfM8hbsDqhuRhWbUm4dARJyti0wJOhDofSTYz
	 DR/UD1tuuAP6Jhi7v51h0L4Wvu1dml0whsoYut9aT1tA7y8g/kpvBvm9A/V7yQgm6uogV
	 5hmFJcjyeC4Az4H6nMIOuNxgyM/MMgpkOzYzRYQHjEZbrfNtArkYoDCm6ER7PPVi5/vQQ
	 9ZU/JzAEsXPbagduavKjqb4m2SUXe3CTZJ8NeBkrS17l9aiImpvQjoxMr1Xsq1Kp2pZ8I
	 onZyhzAqXApm0mvqVrNQswmP+XnYjfIDhFAnsA+ugRejNorODlg9QzXlPZghG4HOkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7883606A33D
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7883606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFxNm3603313
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 12:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=; b=Qvzl9eZ1VvGmIMrV
	rzd3B9oor831s1b2G/gqatUqOKwixMQHh9BZbnZ5dT7Mg8IVnA/C8jXqfZNNAu2m
	T3bIrcFLe6e950XfHRg3kdO3AMnLWoPpxt6hOJvqhvCK3/G9lGSoWcoAeB7g1QEh
	j6JqiEwxmqotSOYoNgp5DvXloOy1nhVWb4jRLcBQNmQICHJWVajh5Kk+kdHY6n10
	ilXS1K5h8YPiI8FiCSMzJxoCtlhws+BHNEH52HvCudKh4td6N0vlsgvxFICkBh+X
	ckJzMv+ftILxnM+khDzptikDLM2AlYzx4BCOn91Fdgr3d6VKfGXUTGcGHttxTkK3
	hEPHSg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c997qg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 12:23:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so7845630a91.2
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 04:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300601; x=1796905401; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=Rmxzwz7LRb8TsY2STUqO4uT6NZ+PWoZGTFCFySb1u/UZrWJQU1BUCf+oe2Vhda52E7
         Jx0DztJQgRCIKr3giLGRItEv7HLr3FNrV522BYSulxoQJ6fiQcuqPkdMp+vphvc2MkLh
         C36bRt7PwzmCcE+swJ8evK+ekjLqTGY1Bscf3gDAsboF+F6ZZ82yhhvie7spNj26X8y4
         raxsESxRU+g/39Dh186b+hCCmcZdeJyjnQSNNUMylVzhBFrmZgrByvW8F3DZ3B9qrdrm
         dk5FAYfEiOYtqFSOF0KECQzVEmNCk9e+GugySVEwE+PSMecuGBB+CfK3thBNztZFCYGc
         ylDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300601; x=1796905401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=x4YbE9vLchEjXmzfM1SZ2thqYd+N5T1F+da/tHOIfNFQMvP3vcBKX+HjFvw5fXU/JZ
         bkMdCWZjTRAhVmYmpYAlZvsoMwBWb6pIVHRCWxj7QN5l8sZzCo+5OgEk9Nzyxm9mNZMH
         N37WMCEnfPbfnfn2xo+Ox35f3xzJkuTs5IbeALZrsX5QU/kj9u2FEHldkYy9KzkjVM0l
         zr+s1hHXegLsNcZR56Kt6gT/x+fFh2pbwKmv+RPZXFAiaHdxjz1GwtbgCE4f0J32dK93
         8jewRg3roL8uaFJgqsH2Lvia5Qd0ifMWcX3D5GdXaDdsrWDBfOuUORgfNh7Vpjt1caLR
         of5Q==
X-Forwarded-Encrypted: i=1; AL+hErGhui3dSL7PMLKv01RxhqV4kCw686ZgwB7hytj3IK4DurEQI92X/4zbShBnTund2moBvGZ9pAYr7LxeQWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OTcavHPfrQ64WOW0pG9/8ZqBxDgLN6ypuXg/QZCVFBBOOMD5S
	MK9N8Lex0JM0KBpk4d+HQpt42j3+6MQtFUv6WW54PpylBv5yHiGoHUAIrU2lxp2yxpNjZw0YWQ4
	GaeE5p+SxMBldMoZL2e8EV9Ba5uamM4bgjdIKDIPdIOk4zMmks1maXvSiu4yzbFWjSQw=
X-Gm-Gg: AZFdTZczUd2EAYBHSsSA9fheOelNwBmaOvo0A11nx9ZoBNUUDOvRpM/CqZMSKFfaGgZ
	zYE+0Ajjfm3j06xbfqIl9wBC/0crQIn3gUwKw1zbuL3nbqQwoB+E0dQbVa1Z/l7LnKpxZDR/Myp
	fOPylG4AVGVEsYvqvt/oIpcJMmVYIUMRFlPJ6uWaTOVnrX209nKASQ1jrIeTQrdtM7fOjEaAw1P
	8SI6HriSpmeRQT5Vy07iQoKmF5cYUvHoIgjKHRQJ5bFyhhqO2DD/mZ/aPwaWIYQAUXtFd+z4okP
	yN2kx2YzLqt4fBbAQUw8Y07lWf40+wAbIs5xypP0YIyLH+63Frt5elHi7AGyXh/aSZv7LE6P26F
	jMMk+KjIKUHlLD9aO4dG1WRLV6cKnTmWSVdgq3dbQ3jhP1DYuB5lhKMjg+BSdxXsteu6FHXY86a
	dBMc8+FQ==
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035973a91.28.1796300601399;
        Thu, 03 Dec 2026 04:23:21 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035947a91.28.1796300600922;
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:27 +0530
Subject: [PATCH v3 6/6] soc: qcom: ice: Drop exported resume and suspend
 APIs
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-qcom_ice_pm_enable-v3-6-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b115f3a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=bm7uJUhLXrpyL1Jry5kA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: TnzZH0YdLcvPUQ8-xSI5zOZGJ6xk13w3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5ABOf0IiXpJf
 Zrg28iLl/IwpydMm02wjmDfmnY/WxWAERtE4oHT3srEfQJ3JSBmvP2itUbtoSjy8JE2nISRPZTD
 kAYP0JWGQUet6Tt0hp+JvfBhzwGAEvk83t+EnnuXioB4QFZAoa97kGsC7MpUtG+xtReOEMRu8ow
 9uw/7cI5PyWl/zmka5YFBYgDf9GtAjxnRUaH8JaM7B1gN4zKmXO8qSC+kaXs617kToqF5hbt7jw
 brwDhC78QVCCW8oDXPbQewkqtXSZukEy+jF8s+YxqZQvR6y1HV+FI9yqwjvpbPyk1i6aS8blDJ3
 DLBqxJU/Cqrhkh/SklSRCsRvJHjdViqqEszVsEs5c+XRlinkg899lpR97tRZUIGAMcMDiDrLEJI
 27MYilhSUd6ZDTQHBx0HlHOOJ5MXmTf+ibEQGqWrtCRoOFsQzn7mqtjQQKOYJRVET/JMtmvVNPG
 eis1Mhfj8YsHNhucWOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX1jCnYey6jgK7
 IJrhFAmzYdmr8DLUhnJIuBAg6BEDRHUGZ3f35FJE4EUHtbbhOvuJJMBzckylVVQ967/xMRepXtP
 bpbIlsRngHKmcqNwv0VYoOoS9tQYPHY=
X-Proofpoint-GUID: TnzZH0YdLcvPUQ8-xSI5zOZGJ6xk13w3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

Now that storage consumers rely on runtime PM device links for ICE power
management, qcom_ice_resume() and qcom_ice_suspend() no longer need to
be exported.

Fold their implementation into the ICE runtime PM callbacks and remove
the public declarations.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 19 +++++--------------
 include/soc/qcom/ice.h |  2 --
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 1fe1f1bb21c9..6246bbf8968d 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -344,8 +344,9 @@ static void qcom_ice_disable_clocks(struct qcom_ice *ice)
 	clk_disable_unprepare(ice->core_clk);
 }
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_runtime_resume(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
 	int err;
 
 	err = qcom_ice_enable_clocks(ice);
@@ -363,26 +364,16 @@ int qcom_ice_resume(struct qcom_ice *ice)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
-int qcom_ice_suspend(struct qcom_ice *ice)
+static int qcom_ice_runtime_suspend(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
+
 	ice->hwkm_init_complete = false;
 	qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_suspend);
-
-static int qcom_ice_runtime_resume(struct device *dev)
-{
-	return qcom_ice_resume(dev_get_drvdata(dev));
-}
-
-static int qcom_ice_runtime_suspend(struct device *dev)
-{
-	return qcom_ice_suspend(dev_get_drvdata(dev));
-}
 
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
diff --git a/include/soc/qcom/ice.h b/include/soc/qcom/ice.h
index 4bee553f0a59..b17f2df0b75c 100644
--- a/include/soc/qcom/ice.h
+++ b/include/soc/qcom/ice.h
@@ -12,8 +12,6 @@
 struct qcom_ice;
 
 int qcom_ice_enable(struct qcom_ice *ice);
-int qcom_ice_resume(struct qcom_ice *ice);
-int qcom_ice_suspend(struct qcom_ice *ice);
 int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 			 const struct blk_crypto_key *blk_key);
 int qcom_ice_evict_key(struct qcom_ice *ice, int slot);

-- 
2.34.1

