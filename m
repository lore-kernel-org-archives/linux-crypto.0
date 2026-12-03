Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300598;
	b=5CnkB7ugkwqbrrmxsx5alL2tPRAXBqifRT8CtkwswFNuX7EFWZOKcUrs4/kHfMbjRQSa
	 q7uMqDwW/SlhOeh+NMbjYjvOhVLg7Ghi4T7yR+J1Ol8Vbp98EKCcaL6161TWyZFpygHJP
	 pmG5JjO690ruSPqT5wEUXM/KjHO+x0Y7XbdFAXMZx6yyUgrGs8ulb4wOqQLa2h1w0taZM
	 W6qlEswjI0m6A2qRUhkLQv6mqEaxtPvKS2qDS6enCgviqzK5tnuIL9kUzfvrCkLn+m3EU
	 EGoAPblBF7tSJXjwl/QdHW2qvpWCDf1v7aHV7GfxZgnOf6CiLP6IgmQgBeiSN2iUWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=;
	b=KnDUVrMxVO4C3x1eE2n/de0ni2pfcZNYGgPPdbnDQ77lltG04coXXw245mGuQ0mTBfLn
	 wyZwVN9UNKEE9Vot5lG2kRSUAdz5aN8VJo+TRijBcC5s4rXY9iOWQPbcnyvgkWuC3gfH1
	 VUM+5fiV8jQGLrn1IzIyd2cYBlrenVTs+DiB5gF2O9fH5AeiP8WfC2iy+cNKZd7bUqQ5U
	 SNewCZVFBVddavqQVaByMSPRyOFGKRivF4FfFoNmghF4dl3oCYbHqF/QADEwtDVHl/SBh
	 7kHlZuUO3GWSnKQW0+IrvOQg7T0XcIrjNDSLLIuDPdFhFHBvX3rp55YiZT2nniE9Trg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzCQG5qD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=giiwz+sl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0A3606A330
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0A3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzCQG5qD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=giiwz+sl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrC6D3390700
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 12:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=; b=TzCQG5qDXpAZTXxk
	nxxYMjAIZ+n3XGoGzweDwbrLGSGZD4bvLadhRj90vF4qtiAutuD8iUETtQM++7Ld
	WUYJt10e6hzuIj+PxjJRGjEt8eZFgl0yHdn5wSIdALhNYCbWmBPbdjSSnKqZiQzt
	SzVbGJLZ3p5bzPEe+JBPEQ+cMyLDg5bIJbIcj5f8J/fLZ2zgZQirwVWEZGeZpJcp
	2/tyhovozyO7A/2vTG+jV/HZUS7lU4A0SDFGToqYrqjOSV04a0N3s+krecQ3LSbK
	2t4d92mANWNSZ5eelreSYG1lmMazNhKi9KWslMokDjZtA82yVoLP4cvCBLTsQ0jn
	Jj6CRQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq03j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 12:23:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so13803498a91.1
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 04:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300596; x=1796905396; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=;
        b=giiwz+slDbnvMFo8vWiFfsJT5v/aYuUBPvJy0MPWuCG8YkFcazfkq3WO8MVH/c2Los
         X/x9YrHrrkZo6+OiVRkkghmgbURF0o9Ur67o14cQibQFeVWc5fIEhtF9ohO7uR3mQSYD
         zuGFn0fCSollfQg2YBNhL5ngwP2CbJMczIOUqZXD4SQXpBm+R8iOd+gEzzOxvr9iEVi+
         KTkzxlAhu20zF8x2P7HxRQ7dvpaMVMxF1YXswHzbg8LIMNUWWbcJvmMxszENWYe2bwu3
         KhFBS31dyCXESKstQRebZJmZADCIav8ykQB7R6VnMlPF5t4IuEGl4FUl0ME8sIqvbCgr
         3Zsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300596; x=1796905396;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=;
        b=t1YrVTNMIQ43ST6dJrtdTan3NwggEKHZw3Yq0stNJOok0xAfbxhjkNojG8pP6itx1Y
         N7qiit1NSNksLCEorZgubUQ228qQUqWRPjAOjJn5xFKX6zYkIeOtXfcFUHJmGQQbNBUp
         OuKVH0xgKNYRv4cVKP1VsFVyotarFRv26jn/CzarLgYXKwRcMyEBb2lu1gDbgl31UeNu
         +RzTnantFsMfd+YKXKMhRv4DUK/CrroVD3PunWMsPyXrm24bRlq8xVC08RgMJnAMTdWm
         uTLNwZc9JMLUhTehf9uqImNMzcJVfy56osPhYO4xiHYq9lt/m/4pSwpftNlJDavO33S6
         0MUA==
X-Forwarded-Encrypted: i=1; AL+hErES7PvReC/FqrH+0K+2OVM198zAsCGjwjzfd9wH/ffyOWrMRGpNCeARdpa8N7zrWM3+UkXgeftM4m2IO48=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HHPM/hPwgm0rJ+fqLgF2shwcx04DGq6I+zLIZG2aZxpdfCiNW
	2jG02WW4ZfXnKfYdk0Vz8uqu9VU020//agqZeFwd2R3kYs5H//3W1BD4BB3uSGsD8TeINjPX+J0
	5nXvoS5gv7NYdXMUjkjNC7NwFTT0rkvI9K6Ppa8NBlkM+QOORZwNWmntE/++9VJ/tQ9M=
X-Gm-Gg: AZFdTZfSQkfTZRPc7flg7k/qFxE6Cpxaacv29dVJdhQJEJtNGWNKEOwfrp+bgdQYENb
	/yrKavDHl6TBga+/Pit5xj2FVkfxMKao0Ie2xo/CsWvlpJ0XI3wrl42/KVZgYXkyhDGoKWkkP9a
	3zFbvBah3RLr2tbykF4Uw8p6FmyReF2KoU7FbgPIDiWWZ+0LwPs9cYbnKhQ5Pr23QohHoVvOvYt
	Xc7qR7Vk71exLKyF5UPfiu3Yk35dhIU3+bZx/3tycCdiCF1f3nQTotOiJZ2rHhnGtHGjlPnxpsw
	FQTUI14fkd2pCS7FAh7VHvD78qkfmBxofY77p2DPcxpv6KSOeibBTWbumGwPnJWApAmWAIQCBc/
	9/iaj5S5fdUDGTk8zac00qoMVu7+qwwQLyEFtyMQ1U02KF+3PdmpAIpg/gaoZ38DAcdl+SCNlWR
	OQl6tyHw==
X-Received: by 2002:a17:90b:4d89:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5b5f356ffmr3833948a91.17.1796300595411;
        Thu, 03 Dec 2026 04:23:15 -0800 (PST)
X-Received: by 2002:a17:90b:4d89:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5b5f356ffmr3833927a91.17.1796300594910;
        Thu, 03 Dec 2026 04:23:14 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:14 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:26 +0530
Subject: [PATCH v3 5/6] ice: Link storage consumers for runtime PM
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-5-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX8p58T4/fnjEo
 2jnmDkAoPMyR4Zt7bJOCTHwdI4ndBnXT+q8WmOfTQSFA0sLU6CTvDCgPkNyDwIJqRaGptF+Deq7
 qoAM4Y5nyftR8bsE/Ton2IbQChDowK4=
X-Proofpoint-ORIG-GUID: L_zgb2SRq9ke70cN1Cbz0dbnYIUys4-q
X-Proofpoint-GUID: L_zgb2SRq9ke70cN1Cbz0dbnYIUys4-q
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b115f34 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FwM6uJs7xylH7oVSeEQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXxCTIKguaf3cZ
 a1JjtQnFf5Bj7m8hTLhIw2irp0F+twlyB/POGNpdDhSBHwYIfHXY+42HeE/BN8PG6LTJ+UK/k6S
 IZCPDGdKp4jnpsg6N2hHqR6D4exVNsI+d5ugqCb5qo1WBypx8ir9+lh4I0S6b6TKwYX0XlF4T/I
 VdyMstkzuQFCDWAW3YxT+fhspKwtFBGPZuTaL4QW86VN9CENNavYYAVmj2F9FnWRATyZU2Ai+aV
 2HLNI21ian9dzd6cDsw+NeQX5DQf9SB8ILfKqOIDI9MhxevjKAeOeP1IbndMbHa1GYGEmCZhrs+
 koLONYqjAOOzgNBc52ojk38M0i0RB3eSKbpFRdL/0DE3zZjK4Bak5gBvkMBM4AIr3UG5aJrmANS
 XYXpEmBUB4xIf58QEHJzJHd2An2i9ZPXFYjceK7ICxGGTxZOAZaZPMIw/QvJuNvvFQ85XQ5DaJC
 6RfrMy1ly8atxGVr0PQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

Create a runtime PM device link from storage consumers to ICE supplier.
This lets the PM core control ice runtime-resume/suspend too as per
storage consumer.

After defining the link, qcom_ice_resume/suspend calls are not needed in
MMC and UFS driver as PM core itself will take care and hence, drop API
usages.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 36 ++----------------------------------
 drivers/soc/qcom/ice.c       |  4 +++-
 drivers/ufs/host/ufs-qcom.c  | 37 ++++---------------------------------
 3 files changed, 9 insertions(+), 68 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 32b1bcba47d6..73b2851c51c5 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -1969,22 +1969,6 @@ static void sdhci_msm_ice_enable(struct sdhci_msm_host *msm_host)
 		qcom_ice_enable(msm_host->ice);
 }
 
-static int sdhci_msm_ice_resume(struct sdhci_msm_host *msm_host)
-{
-	if (msm_host->mmc->caps2 & MMC_CAP2_CRYPTO)
-		return qcom_ice_resume(msm_host->ice);
-
-	return 0;
-}
-
-static int sdhci_msm_ice_suspend(struct sdhci_msm_host *msm_host)
-{
-	if (msm_host->mmc->caps2 & MMC_CAP2_CRYPTO)
-		return qcom_ice_suspend(msm_host->ice);
-
-	return 0;
-}
-
 static inline struct sdhci_msm_host *
 sdhci_msm_host_from_crypto_profile(struct blk_crypto_profile *profile)
 {
@@ -2145,18 +2129,6 @@ static inline void sdhci_msm_ice_enable(struct sdhci_msm_host *msm_host)
 {
 }
 
-static inline int
-sdhci_msm_ice_resume(struct sdhci_msm_host *msm_host)
-{
-	return 0;
-}
-
-static inline int
-sdhci_msm_ice_suspend(struct sdhci_msm_host *msm_host)
-{
-	return 0;
-}
-
 static inline void sdhci_msm_ice_restore(struct sdhci_host *host)
 {
 }
@@ -2956,7 +2928,7 @@ static int sdhci_msm_runtime_suspend(struct device *dev)
 	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
 				   msm_host->bulk_clks);
 
-	return sdhci_msm_ice_suspend(msm_host);
+	return 0;
 }
 
 static int sdhci_msm_runtime_resume(struct device *dev)
@@ -2983,15 +2955,11 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
-	ret = sdhci_msm_ice_resume(msm_host);
-	if (ret)
-		return ret;
-
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
-	return ret;
+	return 0;
 }
 
 static int sdhci_msm_restore(struct device *dev)
diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index ea4a79c98b23..1fe1f1bb21c9 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -725,7 +725,9 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ice;
 	}
 
-	link = device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER);
+	link = device_link_add(dev, &pdev->dev, DL_FLAG_PM_RUNTIME |
+			       DL_FLAG_RPM_ACTIVE |
+			       DL_FLAG_AUTOREMOVE_SUPPLIER);
 	if (!link) {
 		dev_err(&pdev->dev,
 			"Failed to create device link to consumer %s\n",
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..2e65b55f1405 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -223,22 +223,6 @@ static int ufs_qcom_ice_init(struct ufs_qcom_host *host)
 	return 0;
 }
 
-static inline int ufs_qcom_ice_resume(struct ufs_qcom_host *host)
-{
-	if (host->hba->caps & UFSHCD_CAP_CRYPTO)
-		return qcom_ice_resume(host->ice);
-
-	return 0;
-}
-
-static inline int ufs_qcom_ice_suspend(struct ufs_qcom_host *host)
-{
-	if (host->hba->caps & UFSHCD_CAP_CRYPTO)
-		return qcom_ice_suspend(host->ice);
-
-	return 0;
-}
-
 static int ufs_qcom_ice_keyslot_program(struct blk_crypto_profile *profile,
 					const struct blk_crypto_key *key,
 					unsigned int slot)
@@ -327,16 +311,6 @@ static int ufs_qcom_ice_init(struct ufs_qcom_host *host)
 	return 0;
 }
 
-static inline int ufs_qcom_ice_resume(struct ufs_qcom_host *host)
-{
-	return 0;
-}
-
-static inline int ufs_qcom_ice_suspend(struct ufs_qcom_host *host)
-{
-	return 0;
-}
-
 static void ufs_qcom_config_ice_allocator(struct ufs_qcom_host *host)
 {
 }
@@ -829,7 +803,7 @@ static int ufs_qcom_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 		usleep_range(10000, 11000);
 	}
 
-	return ufs_qcom_ice_suspend(host);
+	return 0;
 }
 
 static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
@@ -859,25 +833,22 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
 	}
 
-	return ufs_qcom_ice_resume(host);
+	return 0;
 }
 
 static int ufs_qcom_fw_managed_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 				       enum ufs_notify_change_status status)
 {
-	struct ufs_qcom_host *host = ufshcd_get_variant(hba);
-
 	if (status == PRE_CHANGE)
 		return 0;
 
 	pm_runtime_put_sync(hba->dev);
 
-	return ufs_qcom_ice_suspend(host);
+	return 0;
 }
 
 static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
-	struct ufs_qcom_host *host = ufshcd_get_variant(hba);
 	int err;
 
 	err = pm_runtime_resume_and_get(hba->dev);
@@ -886,7 +857,7 @@ static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		return err;
 	}
 
-	return ufs_qcom_ice_resume(host);
+	return 0;
 }
 
 static void ufs_qcom_dev_ref_clk_ctrl(struct ufs_qcom_host *host, bool enable)

-- 
2.34.1

