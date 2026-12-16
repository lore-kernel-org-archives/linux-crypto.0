Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441432;
	b=3T+r2iIGoraDZ0inOEmUMKKANg51qzZRskMFTDbTdqzAwFgooCgk1PnN7tpLThlqunid
	 3pkay9MztuHN/zPT/GEsoqHI7CHMw5GE782WJb645CfPqcMQGkqI42UB3pW1YnkCK422l
	 GL2pN9hq3c2soyLaJCdr7duIuQYqWjXU7mDVLemnDXEVT/kdllpqLTNlC8QmtPVLcBTC+
	 veN2nKVKH8kXnHqmnKURTAf+Pb+D4lyJb+rJckNinR4RwbYGGSmRVF8dJXJLzX8CP/UME
	 V0URAojEgsfeOp+X7kgPAdNt3b4t4obpygHz5+gJsXmOQpWBZv7XIOt6OgeKypEYzCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
	b=liAP5Kc7+jq5uGEFKMJIYTfI7scVZJmS55necz387aSBaz3NmXB/QudxcC9uVV9frZ+x
	 q7jOLMuuJ95mDf2RDWR3LHW7q8jS3fHTOLAIXLUS0coDsDf921o6ee5gzMCW1hJoIBpPe
	 4IpjmYQoBOq7iLdOXPTDnK9tiB6x6n5D/t4xoxMLKg2BLzHsgJ/8VXrrkH2jN3RhytRxb
	 RQlcKJJ6Vt0JDPBvpcxsYjkRUiEaJM/vo4q1b0hl64XR5pelPQp/hJN9dWnmjmq4CEMqR
	 f0VvlKP6tmNikc7P47y0CkZzjFTM8mgLV6M/RDehUuLV7flRtWXbP3999t1Mt6KEbjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yf+HvbTe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FED1606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FED1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yf+HvbTe
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpJB32019474
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=; b=Ix95rwiPjDrCgpTh
	b5aowUQAgeOU7LJPToIc8MHNHtQsKXQbOys3i69yYqiAaQiumhPJ1GKQqAYDtw1o
	ukH2TNZO9S6eCE7RUVbg8fE3I8E5g+5z5m2kUeHnPzLyGHRMJhVNyAyqP0XQlXWG
	h3ZssFlmNZvz9BdFB/X0nQThpVt4lAp285NLViZR+GU/N5W76xa5Yg1GsmMUfjU5
	8fKuPfZNAg/eKdGgh0Quc465TfWb+Kt+wBARW0fGt1vynPB/Wtsr7/2ZAiSytcjN
	eXyMQqQM2POzQ46Ikzft44LLkMsbzaNyqJi1SBEYjCocX4bXOvRRBR9UoTba1mc2
	A1mjVQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71k0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:10 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2935309a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441430; x=1798046230; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=Yf+HvbTeKBlvLplHy5UCvvygGldmmPwj0JHras4xTSjBsYe5HAhA4+T3nBwN6vuko0
         XdRHh59vjIcU8pSFSkKlUsAu1pQZWNUcD68a+hLYLt19lEXPpY/AtjSeL+Tb08V3b7a7
         LXsOiVkHo0k9YAnWPyl4lEgQZJBxma/jPCky2JDwsI4zzaux7Iwxkib6l7Kk4Sy+/PzC
         8z+mVXBwL69dO9NTta88G874dZHq/EPZrHXu+fTiCdVIGXBeXFmo0bJePm85lWSxScSR
         F6P2s8By/fbqlk4ibh2vhBbgnhmAz7M5ieOkbzxo0BDvmRLydSWOAXSanBskHRoeP+ZD
         mRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441430; x=1798046230;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=Sosbek84CimOZ9xoaAnoOQifAzPMvyRZXlD3iQvHHyatT/a2bDGAuyMQjhOvIDVDcM
         F3BgHhTDplnxGyOdI+Kf0g035NUtgZrhnt6nFuptHGUd3jm7LbwxxKVjehkKStVWqqIA
         kYI+sPBKF/NV7mZAZIh4hCo+vt4bCKW4c4FfHe6EKYW1AGhc4hsHZjakKFBTvbA+n1QV
         Wq6v04f0UacrfvjaMZENDzk00oSty4hS9tk+DkN76H6AtArNJnWq2N8bQzZ6M/wi4Gzf
         u7OrGFyWkHI6AIyfy39hZhA8QRevShtnFgcjGFo/9LHb50fPZtK22DPTbY40K+U/tfMZ
         8f/w==
X-Forwarded-Encrypted: i=1; AL+hErGwKSJVlVu+rDmak22WoXiQ+RPkUrH7IDxe9tRcw5cWOxXM3Yjm0AEx4pJf0Cn7WQHds0DVz6gUsnWRm5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQXkM35NNKcmmAwTX/vWVWmLZGAx2dHDZWVfFjxwDMZ68ajK0I
	b6wlJdGBg6gJGGkwp5ZQYXwz0ADc98o7pi9Vk0Zo4nW/UuKB9QztWopHPhQ+8DdQIpqbQ+prg+X
	NuqgXjShai7xqt0ObUezEuwPCFtTZd2nHFWwX0YhhBchX7U+NQFajVUH25HBYovL6pfY=
X-Gm-Gg: AZFdTZcOrokGaiOcwlPTtWc6YhgSNLjpFx723wJSmHeQPpkt7W6pcWkzyCZwRLhXWqR
	a75z3ClICWnAgbt8jWLWI7hq240IN8ZcWqk5IA3c6mlKE31AblmoggszTQ1+/HnK53H+Y/HJzLK
	8nGoSVyTiWEfTqIp4M4LQpEpjNGP//Me2SLIFW+4BCMEShHRdClP+WJehvaepgOacmkMiOroycu
	fakGCddvYoa8tJI5vzojtH8Mp6/iAt8IW+ZjHGGWEIbmz3CYiuPKaAKKILU6p36hNx37kOUpz41
	J54TUR13lOQmKnQIW/F9mXm7cdUDWHsaXQ0aLD2pNV9tbyugcco3iTQ/AMLcHfSr1bjmhZ2oL60
	n6YEiXDHAz850eipDanlD1ofRiBPZ0Paixh+sGREyralMXXIj0znMDarFfJ+mQktxojxx0J0Pmd
	7N2Ya7UF+qs7jo71/pOQ==
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779931a91.45.1797441429977;
        Wed, 16 Dec 2026 09:17:09 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779740a91.45.1797441425745;
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:12 +0530
Subject: [PATCH v4 4/7] mmc: sdhci-msm: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXzzY9Pn0x6ZdV
 Alifvm6d+9t69opyCDCO8nGVuPVOjdEZpmZ85UqpeGren7gr8YrHsXMDfwpg/tTUZd3InspifWx
 LaFqzhB+Sg6vYFxCW3BPm5OVpDaJCqk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX6U16VW+Fi6ln
 m2UiAI3TinyKN3A29avJcOFJrI5/INFcjI1TMsgBZO1t0D+Cx5f29zjc8A9mIgxTfzzmI2h7ewD
 iri/N4cb0pEkIkGVOt00BKmjvT+BlJbEddX4uyq/nutDdp74hHknF0UtWjUVpJYsOZLx/JNiHI2
 6NnDwtEpKDfDJpLWUfztRDiA4/aQmMbQjyNToXpVbfuzxINP5zZ7nOsOOz4490ISE6L6cVxZvtO
 VdmXnOHxHJKU1a6FaHxiFppGNGNXzRgeyridT3sbrNAmz2WEE9FIp78RuMJcoS+4zJRw5diO290
 tNsbmOMDq3MUdaIkDIbCgHlDhilkROuzUEdMs/njXE3RhOTKyEmIq2jZeysXsYBoqLG51/6wUCX
 nLewrb4ihgNU2B2GTSGrg78GxBGxMiTK6njNiW3f5JlcfUcgjVS+4KQvRg7cHMahwc+LO64UdEq
 GduUV8LntMB0Rqp3rEg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22c797 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YQgLZjDbzEmy5HfURNkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: JUjxlqwoEyQQbsxc89Kr5R2bGmiHgAuR
X-Proofpoint-GUID: JUjxlqwoEyQQbsxc89Kr5R2bGmiHgAuR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

sdhci-msm runtime resume enables the bulk clocks and increase clocks
performance vote before resuming ICE. If ICE resume fails, the callback
returns with both resources held while the controller remains runtime
suspended.

Drop the performance vote and disable the bulk clocks on this error path
so that a failed resume does not retain clocks or performance votes.

Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..2ad9212c6125 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2978,19 +2978,26 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (msm_host->restore_dll_config && msm_host->clk_rate) {
 		ret = sdhci_msm_restore_sdr_dll_config(host);
 		if (ret)
-			return ret;
+			goto disable_clks;
 	}
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
 	ret = sdhci_msm_ice_resume(msm_host);
 	if (ret)
-		return ret;
+		goto disable_opp;
 
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	return 0;
+
+disable_opp:
+	dev_pm_opp_set_rate(dev, 0);
+disable_clks:
+	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+				   msm_host->bulk_clks);
 	return ret;
 }
 

-- 
2.34.1

