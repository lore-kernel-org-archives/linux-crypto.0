Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828948;
	b=VB7Enc/YCvqFh9iZQgKLJMVzmVvzC9SNbSEGKwm/QFWioiZMUHmjCpayroLIJpxlbVuh
	 SKy8pqsDHhdFtTHoxZtLgr7Y6ga0iuP0tuW8jgLlXXeaflDK+0z76YyrzJMURl77nhBKN
	 vkg47Io2NMo5IzNwKP46elKKeZugbwuGUHR9X2iJq/J35FNT0mBQzJzCWawlS8/BLHZIF
	 dNL09We5I7t+LR1+S/MjjCEv6B8j29hyrV/Eu7NddkQj+6DnF4RQZxw9rmyQ51mJwsjJT
	 MTNVHQQXbiWo8g+PbDvleEkI5S2M/Wkg7rGPDY4d4h8L695yyPSQswXlVb6m0i+0WNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
	b=zB/4svMObu5RHgNgA80wiv5knJOTQqGc8QtfhUmRu3GPzCHUQRWcHVpyOTM3x8jSJott
	 SAeCyP1r/MfZ/Hp2X6MucEzV8/VzhF0ZLdwUu9ktieGd3hGmD5g9Y6Y/km/k/AOzWCHRn
	 IVoBOjQCmdYXAOD2oVDR3MmoVreTbVVkNXl37rYZc8rvp5+tOdtdvQf2Xf+iK7vOVwfnx
	 pT27J7AgtP7gmER9kSHKQkxCOYqb0JkZYsfkT2i8tPeuAMks/4GwYaukpheKWq0m1lAPV
	 uJZoOm9jiPQiKH9G36VmisZqDNRHWmyEJMvcO+zrgLjgyRY5SOVra1jzFKPkaIr8G2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcV275pG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004A1606A688
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 15:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004A1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcV275pG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEpvH1063623
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 15:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=; b=Vdy4cBt26U2i8MPH
	oWeEZ1WAmoRTzq/lxJ9f8LdNgEwMN3tFPU7WXc8VEk5fynDF+ys6VBK3eL8RxdeO
	h8WNEs74DubHwZqWsvuuQAIR/Z3hIRWttIL/BSlxobXKxd4pEd3x3ijcbA5R4yZW
	H7ktJDuWsyKC91ISZ1vUBbXkSTxAERqifwUKEP/mKWjXzBUC/RUBCthIRt75PfI9
	ciUsV5P+Zwtw5/NRxulRkOYV3v0DNwtGQA1mEcdtGUvwz2Z+f/+UD7jx0ArikZJ4
	xoXYMEGvQQ4aBk4bv2VXnbStmr3GLzcKjIB+1HcEr87gYwRLTtGpe0+M6Ky/teHX
	Yr+Ktw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs1ym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 15:09:07 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d09fefd7so10805747b3.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 07:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828946; x=1797433746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=fcV275pGjc/duXc3CW4693DdXY7iFu0DedbRp0U2dEjhZMiPiOwY9oD4TY7Q51t6MT
         ai1iWAc5SWGHUvMoV1wDK6YNthy7G/+hJp/tGIv1ax++2XdeZPglAxuyTy7EOqmXLhMJ
         Qf2Fae106GOrgFMdoTLiFmfhVSDtbGiZCmcTTBwr2dfq9cU6R32KNi9Uwt3GVNLuNoEe
         o/ooy1FoYVutbfRtYpPZJcqWlX99jOdfrx8RfzayHkUyLHYpfIdnR3GsZkWY5slTPRba
         REKQNbuS8o6rNxNFWBtq03VFPrAUcHBOVEkK3p6RYm4qlgO+WSUM6be3jUb3901CH2LQ
         B9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828946; x=1797433746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=iMiqPbEfehu8Y+1TdfVYQatiB7mqQoOq5kwMKhsXbJptuwcTiy4bQSAvcYSFiHBt2h
         VodreUkRsVW1w7bc9Se5H2IPossUafZSZOOuz9C5/zbR+roIvBwvA2Ql9+WnTlyGyluq
         Rjq/2lhBu/cTdZUDdCjeZAdJbhFjJK0XWZfWfGeLz3K7Di7Zk+Od9KFoB4ubK+vyosKz
         2ea/MZs9sHwsGzcrt1lUj3rs2vmtCBFTD4zu7OgHfW5SF+OtOV/uc2GCl010xUPBdHM/
         58gUAjHW6qWkIUnhnypXDmWrQ3sAKuAJlZQF3dvRqUcMcyLUwYN/z00jvuyulXJLUl45
         SxVQ==
X-Forwarded-Encrypted: i=1; AL+hErGYOgw8uZqAUEkBitlK/xZ6AmMr5DzwwOPRtdg9+RDwzJWMcU5t42RPQLTVAItSLiUTeFJdnXI7tLZsjqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s+4+locaasgq0nif0Gr95KUcWoRnWL5dWardJJiC+pmDJ4tYG
	Eo5/cWEzD2ML+fYahdLAwzQvDii8noj0P0+y64V5q5jZKC+k89vvPlDYAEMg3yesVHCLmApcLGW
	Y3za9QFua2eMDY4hrpfksDsOkPYJdUivhMBMj5UGDqWf4S+w4nGuica/VUPJEwKB9uiI=
X-Gm-Gg: AZFdTZcYxqOJvFPpUy2XFIj98Sq69oRB9gQT9dB4dT+yktOW/wD57fnzuHuC4NE+jUq
	TvxE3qwsZtdHpPc7vsJEtbI8SMYB3TQuzR8XBAjRGFJpmQZTse6/wolgu9I66bbgiXWwauf2kdU
	2LayJrwyvGVdRHeLv+e+inklExWsAzT4OGUeQ6TQl8WhlFi4gCAPEC0E3yj3KTvLzQmgPu0qoOg
	/U+IzDC+MJ8W/NMc5NSfC8ikwd5lfHBU3Hrxr1ym8LyxpZ2sCkgdl0yTaKfUVp39KrpiG+cF1FK
	Hhk7XEuH6WLnbPEwDVm0bc1omuQ2IZdYrkamX6QfmsoHCMVKwsjN7CKax7ZaYVgBjGHLiSKbT9s
	XTb0xDP2Md1eVl49pz+2VT/vpFfe0iGmuDOQS4sTwiROBv039ghjW6yWC5ki1ld1NpsRBML9Unu
	ejho4k5SujVI8kxEnNug/qhO5VPJVx8wu538oTwB/gFNIa1FxvybAOWxDBue/GsrQ=
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108837b3.42.1796828946375;
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108437b3.42.1796828945728;
        Wed, 09 Dec 2026 07:09:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:38 +0100
Subject: [PATCH v25 06/11] crypto: qce - Remove unused ignore_buf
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-6-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3OlcFPgbKiik1SKfV1TfJwGI0sLY7GugTzS3IHjgKs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW7800vpHBPknNJOdAOx4/Dv7ADP6IAR1CLnC
 i+UgtAXOOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w019D/0WfNF+vphuHhWxt4zDqqbZV83zvsi9vz3bZQ9M5bP9VunMDSpHRd3VmGoAjwdml3KEeeU
 Zp8B0wZgTBoB+daALNbDJ2spYIi3X8OWfWyfUGzi/vR3ZLrv4PayzPjLq6oNbWWWhZMHS1oOL/d
 hW26D3EmVETW1nvgordK4TTvMLKB7myLXDsyJGWt1iwG7CTToi/F0X+P72REL5LRiYTc5cbA9T4
 /zjJGj46loCETBEjzA60h505bQZtceM2ttsvtC4ZhmwDcCTKq2mx0NhxaP5+WXlBU+tDssurG3E
 QreSsMGXdHDhiOJpMzH5SWdDxsS0lUyiZHH48A9rhUSblzWqIvJjjF2SwFZSdt9+NeDCT8utt0v
 sy96XddSOtBtQBUaSaGW3a8VIVT/qHo73J9LeH57kU+cwgzg3kddMn3fU90Kemu3WT2Apj4FQzF
 4teqmIncg1zOQW/KZLCeVBmTnsryNt5H3IdX6mvGnZXlrDCwgyrAzbdRLrwbRG+8v+vn/xWwQr6
 84bHUetm4Stz6vfS5nAI5jZV/c5C8pshQLCYvwAK+8X5F72zxmFCAr2VS+edmLieLi7mKzp30Qz
 vTnaKMkBIx5TclU6oR/XX+y9t2XrvUsZTnPtii0Q58fKTo4Zd/oG4mskHNQx3F/oMGiRkJg7t13
 eEk3KXhMSDs1eAg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196f13 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tWRRbWwrKX-5tUpmLDIA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+JgrxQqX2Kx/
 AGvhtuaj+7eJgtKchyYMTDZwr6Z5kqLnN2p7lnQX9dg/B3xWe91ltVOq8/Ip6f4VRVpGxUNV7AT
 wglVvvAOcxDHn7T9MDHMg528P66aFhc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5vsVwpEQItsG
 Old67dsiPWjpw2UKLwU6p9Ve6NkmNnTsRxiHRv0XXon8HNl0Ev7QQPZMNwfCra9iqbYG8i0pQ2q
 Q9ngxH300O8JN0n8LiMSIcYjr3SmFTWrhzz2AhGDD1bXaSHwrsCoaMYMSZOB0zo/AklL1YfWs+f
 h0oeTRhyzdCOA/urmj/1PRgadrckeKGhdA83olSUPdrWkQP7WmlyASfqLiAQkL4zNOMp9vfvd7G
 65+vLQ653zUaxXNjP5OQBTiAOsmJif4395foarvwgqrdWJjijV16/7nOLgGBYS/ZxULqJ+9rRoa
 Xi+LpdhYdyOnNymjv2CBoeh83wHs5tkGmKCF3fibz5pjpL5bjIttC+Ix2h2DWhl2f5sEDu64om+
 KdvszEykibUYfsz+9tBgi25pfjIPDcWyOEJ+ubejEfngw2wvEVAMilaBCzgtJvjnuHUaVUTc4OD
 qTV+yR2ShiIfYvOh/yQ==
X-Proofpoint-ORIG-GUID: 4QkB3hmxvSfo_B20Hsb_edhnv3TCy4YP
X-Proofpoint-GUID: 4QkB3hmxvSfo_B20Hsb_edhnv3TCy4YP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

It's unclear what the purpose of this field is. It has been here since
the initial commit but without any explanation. The driver works fine
without it. We still keep allocating more space in the result buffer, we
just don't need to store its address. While at it: move the
QCE_IGNORE_BUF_SZ definition into dma.c as it's not used outside of this
compilation unit.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 4 ++--
 drivers/crypto/qce/dma.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..8869b77484d8ba938f2b55be19cef4d1b70ef2c6 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -9,6 +9,8 @@
 
 #include "dma.h"
 
+#define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -41,8 +43,6 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 		goto error_nomem;
 	}
 
-	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
-
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
 error_nomem:
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..fc337c435cd14917bdfb99febcf9119275afdeba 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -23,7 +23,6 @@ struct qce_result_dump {
 	u32 status2;
 };
 
-#define QCE_IGNORE_BUF_SZ	(2 * QCE_BAM_BURST_SIZE)
 #define QCE_RESULT_BUF_SZ	\
 		ALIGN(sizeof(struct qce_result_dump), QCE_BAM_BURST_SIZE)
 
@@ -31,7 +30,6 @@ struct qce_dma_data {
 	struct dma_chan *txchan;
 	struct dma_chan *rxchan;
 	struct qce_result_dump *result_buf;
-	void *ignore_buf;
 };
 
 int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);

-- 
2.47.3

