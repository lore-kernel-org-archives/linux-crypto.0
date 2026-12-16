Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441422;
	b=FXvejxVSxbQ3KkGXWxB7l3uKH95FNfcxPIQnLbvDz3Y6uzO4TcyVNkk21e+ZXdU99acW
	 Q7dma4HdhSBQcoMhKhK0q4ZQ+PwrvMV8h/igL+PV+O8qD/EsmSbtG7WzQUKkFsNBhXz1O
	 bjGkmQWAnI5GzPd4d2Um20nMLYqWgg3yihLhH00cgmT7cZ0Bwg3srASMpzvidPoskeA5c
	 kuF0SMtCAvZ0pW6SirhMV1qkOiaV4mKLh0be6RpYr5zgszFNq+78fli/BmuQtU1dFiEnT
	 thVhnnbfkFtbe4O6MBv2cANnBaya/iAAVBFag5dCJFel13+JuXnk1DgAmeox13DIA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
	b=2vbWgTGg/yqVxhMSPkCTud6SZWcc5XsH9lYefW1/4RowTknWNnzudIK6zkCWFCYQAV4X
	 k/5Fo0ajKTH3BKUP0ncREQWkJX8KvRSlUWYm+X03FUnsEe0BJl3lSEeAP9c7A2d/y1bzK
	 EMTchoI8+4kP8cpLDW8M+MEStZgP7Lpjbzwz3ct94k0XMGP+hmOt5TQRxO9rOdwJcgCSb
	 SVWkb5n6HpsxSYZm56wKtKOmLH//VYbA2dnFgwHyobdUL9XK6b4zuO37PH2q1G9hqUO4i
	 osFmsaJBdvFFCH+SPUBDNWw5xEH32OtVf0IuDvOgQu4hoi+zRvV0Z5JPFUIQfJB3EMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A10606A326
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A10606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpDM12019174
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=; b=hwAT3ZhF8t/buNdR
	QP6SCT5S6vpR7LOuVRKjt10V/T0Z1a7ewNxqWc4IMwYJKIYckC9YCaI+SKHj0ljn
	gwLX9XgoK+UqPZ3gC3RWhjT898KZS4jNLQ/KzqQ9jCD6gEYyZVGAsfQj+s2Hgu03
	PptmTKWAjFyVYRAyiOyKJMB7euyKToWLu0pPQggSqiT2Mg41G83H6KglLGHzCB7P
	sunwzuAPZslj9ppFAXd9/N8TKXUXNDGpT82QB0ZlPg+WQPP4imMwXIbSGO8TRcMy
	/rHUt2h2902aizqt7kmcTdItGEzL5qx2PtvBoU4aCNHzcQQ6KhzYXqllZEuLcZwU
	A42u0w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71jy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso37128a91.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441419; x=1798046219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=fxso0ljKeGcdMn0GeWb+FDoMYTFCOfXYyArRtCgns+t/+zngxJKB768AMhcl9f+Lc7
         UGIbPeDtrsOyAoecVfS79laICSIoqnddfh6QRSVbG8CuRKCpOQCEzmss1GoMGybAg3vB
         vWmgsVmGxnrVcv4LVrcoowcI7zaeqkffGqI9rHeNLqtmSSWGa0SboBW6lPlJErnQMpmp
         +ssz4d0U8Pk4MYiA4+oh3xaA8eT7Kf9gQSF+ZfcvC0bzumTu6E5fdCBc2BtUdbk4sRVo
         6QN/4GlQAbCGQsJfxOzFWgX1gI/B9ZEketMHmvk/FDoMTr8Pdu075wL1NmuRYjWZdFqm
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441419; x=1798046219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=iukmM8tEuWrGl/IZMrSGWWk1Cloly3pT1DfTjanvDq6gAhS1meVSWeDMH8JhvFUQsM
         5MylZpbbscQh+4K08cA+EqFM53KRqds7iE4jaM8a08Lifcm53pkFuUX4wCdqC94AtUhf
         Un1brNJjFMSR0KEie7+LPhvZYR9jHazOpttDxgvSRaqYORIsmJN3gMTrn9RPH2T/BA3B
         sDwufInbxw/a8j4jNjsT35kAVjEe+PbkZYDOE5erD1smVpfuFwsTpq2e3wluwn4A7EzA
         Pk1o1WAILVlTpNYcipN4OJfZ+kD9RklAkg5fAbMMVX8U6S08dk9nCxMZhUtvXkMgEbjc
         MMKQ==
X-Forwarded-Encrypted: i=1; AL+hErFZnYWziDST7eB43YFV8zms5X4fhavjQsFaMDuCssWsEsjUtYd4HmgLfhrLF53luc8peCgDaQ19KEnY70o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUNrPzy3E5WtR+I8fV8n0R+BW2xMBFe+fgIP0KQDpTL1y+m1S0
	+UdEGtxGiAlXFPvmZGLWT8VDLJokGGTJpkkptpFFDiZnHAFlmzzES4KBJfF5y0kZbznxbhN6xtC
	nk7DT7gV4F9bJP/8+YyjgfeV3u03e0+9f7HP4Vm+vCeKorzaq2DISgSLpKgnnWJ6Gvhk=
X-Gm-Gg: AZFdTZdBoQYwUF+LMVfa8GJmg5lOAsjhJvRNfEst4jsi3Xgh4jUPELBZ4l2CRJbo+L9
	UBTsGLP/CUOyWut6vMdLi8Dpvh5kjSzHGogQFU0P4xBEiwFgWBCmMLpZLwdFKqwBtXtp71uIQtC
	l5GF5vlYDLgMqYhkbLARIK625rxCFtZBtU+dEE0uQTp0nFEdERuIUvroQH+m45pmePGxTX4CvGF
	sIO1HrYYx0Ss7G3UEb5P3yhkrHo+5xbs8n7r/d5Yov/INsm2C5AMCIOMYwr/KI1XXXav2fLsMn7
	A4ESYRB2A+hX7XYAAC44AUGzsf0Nsdg/L1MLEpgNj9S5VkhbJI1C+usa6PGemuSSR9gxJVbOtnM
	42cbGTnWlkjZTkWo2zLfY8x4xM/LdE3dExN5PlnKAqMkXIL9kCOhZAEYol3bmgxSfKY0g6Bn9tO
	5x9GeslIPhRIoZPL7b8Q==
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730360a91.5.1797441419233;
        Wed, 16 Dec 2026 09:16:59 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730331a91.5.1797441418691;
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:11 +0530
Subject: [PATCH v4 3/7] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX6MI6DkMdY1RB
 JrSzCMLL49pJvP9lbVmUDjAXgPOhW4JppSHopIxiMZKwcUpqG1m6qBSZ1+/usRM3WY/R0vDsJim
 gr8YukMBoRA4LIuPZzdDVFCbBfbX8ss=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX5JBNUXSJvw3W
 LGW9cms1gWCKUNwN57gLy3Vmp7ZMoRQyogdx8dpGGu/VE6zSvzvR4rrXT5OnEkq6PvWtWPhmJ4S
 ygeEkrbu2zRO59cqcgojneW1GhIDbP9BncnVDqc5x2+uM6gTGAOc9hJwXuJMosloYKshh5EWM9Z
 tLpVZMkt95K1n18Xct5tsEzAcBOydlf+K/166irnPO4C2HLU4xAPQHwtWRyK2tUFAMNGPI5x5vk
 X/njoDzqBRL9BA0UFjthIxhq5he6kQtY9qD08I+BqtybsLrXnlRkaPTXqVRNwR7h2yzcZZV0+yd
 FhDLyVojNXUw/wyKBrTzQPZN3URgEoXxj3SpgfKzH9pb++jPTCPZCcuQl3CszyMGl86kzAZU2GW
 1QM6ihZHaXsxqrEXRtVFeGUztCwUgTuQ7CvjCkETfy4shaE9xZPXHsXgx0IhqgT99J6OJxu5Nnm
 QtYuR4PMZ/NMOVW9MQg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22c78c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 1Z5d9mOqf5SS7gAcXvX60B8aK8RdaJEy
X-Proofpoint-GUID: 1Z5d9mOqf5SS7gAcXvX60B8aK8RdaJEy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..d2e1dd88219c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		clk_disable_unprepare(ice->iface_clk);
+		clk_disable_unprepare(ice->core_clk);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

