Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441407;
	b=ACRiXwHGW5S3tFK+7u+cCOe4KVuo0TJ8YOFgU8BtfOVbxKoC9ziYizBTt+LAt4AYw5Zi
	 OqpedIVc9m6asOxZpnmy0jMJ90WgKBhpmcW/PveMoaQYq+gOrS9vDaJ+yrIRE0sSnCRYE
	 8VFcl9np8HYROwldvRsoC9LaW31jKdsMdH63uBW+WajMgN4fH3jJQylF9+PovUX2fk7er
	 QWszOlVFja/fxHb2PeiBWyuPOwAPD9wWq4CEK03B6cwXQBAPia4f69gGSXjonxUYVZi7r
	 0mwo96FxZOL9FgHx2mNLyJDoK3eAmXyfsuIqnMb8pPl+DdpKohevDVUvhSoIfVszjrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
	b=0XiIJoMYw2d3VbPYccDXlhk3iYXQ1ajHma9/n2mx9RbUbBmDhi2oQL7VFfQKMbFvhgfm
	 3J2uN3imoJe6SxvRq0TU2ABpqNNI0EvckGa3WYZyhy4oV1PQiv3SlrLo+WDa9WbAILJYg
	 n1We+0BkuDIdpoDc3q1kEgq5fcRy3s9m7/IZo8Y0ej0rbvXvo8FKhCpjuLnnvANQI/nr1
	 3gZ7TzP+Kqd0deGY+FbHYDNXRpaxDlWPEaMOv2VTh8CzWO2MssYNDUwY5X9KWUcRiqddg
	 T/Q4sVmo7cWLPsK35pVzC/P6TcxwLdabw6xdKdb9DIjNbSpPehlMVXI5fBPc05/4WIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43004606A326
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43004606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpqUQ1467636
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=; b=oUjmLQOKWg37+d1y
	8PMkMtlAAks/OoSpvjaQcntR8hD8rH9Q6mwKLS0hwVcq1vPl+V+jtUTlF2QXvyqV
	mVcSKPcVp9hgAG3krdDxq/p65e7s0G9mPvLKPS++RXrFXvDTcu+WY44X+ZkSsZTA
	VT4mwKZxY547ku597TlEiIbbBbWK7y7mpvnd0afDHdb8iAbsBPLJ7bfLXiLvQSOX
	XoOsHogTo6B6t50sEYfa+CjSopTPPpHAyRZpuub+pawZFAULiDqlx70cp33BLNgO
	m9UJ1GW2okYI7Xe7IqndWqeLOElhpt7YkoHPh/vkCxeN/r637QC9264rxG2n7s/3
	Pag0ew==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u055-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso36861a91.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 09:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441405; x=1798046205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=I4YvdfDHSECjqpLWejH4B/Nb7QIIIK6zZZLucUTgbMzX9Yd02/iYTxn+zC3z/KNs41
         DDkrDRFGr04aELZmEcQQbnn3dTOoem2h75MbjLebZbqwjERGN0ULpwjT/n9X4CLcw73w
         +SWrV+g3jiP21cqageqWqB2DqE5zFGJTktxdS1cRWitkt6OOhKe5fK+vhqIhXxxfnrOU
         w854HNjRiyaFf2jMWMnyI4mR8sPtzKXmEc3IMdLoxGBWQQ2Aadce48oKpMUCApdigneN
         Wc1DaPO8+UhQbBpnNmMwOKszXepu/zBFp/whURIPCRVGP1dNfCwuLzyOFYgyW4fEqf+i
         Nagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441405; x=1798046205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=RR4s2za79O7RXqf3wcAQfoeF7n8QFh1hFnQMBpt8JF0QdPAVtUwylIRZTcI+0l6xdL
         2Htbg+4bebt3xtBK8sleQT8LVo1pDedOe6peXh+ElCs2RUzq7ajuVzmEi3kbiYYQR5O5
         9efgLXYAh+YKeuGv+W3ne502BCkgILK0z3gU80R1sHnh0UfAV1VBuntl31QIIM6tpX1t
         ZykJ2vVE/xDL+Dvs1NKbNfXQ5M4M3l8d720cJLbKhHbUbEoKOie7WEYb5xGQknfo8C+4
         r+HZ6+1IuOn2Z0HOrftZsaP+AxVrtGjEiOAKUowMo5bu7+8I7fdaWnaBpousJUGU9eaX
         sHfA==
X-Forwarded-Encrypted: i=1; AL+hErEKxBsjE/AwXGkM1dYCpuqVE+lltv54RpCbOPeTPYPfa9j6vu56gi/aFqlNaDW5nwIXGgiEpfXL1vMUKNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsT3RqyMnNjIRqyCkCVHxmD/pfU6E8wMLXaZA+aWpDL27+MFra
	OPYXyHVWhkNodDyioiQE2id5rSbedH4ENs2MHHqvYtCtwVxUr7OTfiPwvkSFM7oeKINKX9y3j2w
	KxE67XiHlisgjfakcl8kBNpjuCoXA8pznDRvaeSiYzFRQ4Gt52k5q1L8DJ9c3P2OSpiQ=
X-Gm-Gg: AZFdTZfqVeL3ijSF7qutUb1n8mfKqXvy9OpYE1Tywvby4/DbEayguGFZZd3r52/32Sk
	oJxAiQHnJBmhOKuduUcK6+KfIGZt//AgaNYHbfX8PGBBECjGPcEmxHXRek2mnMoRuFdk+iMs5Y4
	+xAMfzzlX9WOFPK3hqyD7dxU024MJ4Mc+4xK+qfO42/s663JwXjT8MCytccGch/++4ILkmmpK3l
	qh5Ry4IkmmTMbTp4cBvEmh0z2dEIJs+zm/+01DCwD+uAwvnX8xJ5bPx1qAhzLrBVZTCI/OHdKXm
	Lc5M+Xta7YIcKpUJsN0Bw3t8y1itYuSRV+T9H2CUye8xRkiuTa5WfqcLMejI7x1ZnfB99IDBwRd
	BSNg/YvlJWjs1iXb8RS7sbrQmlOoa3e1whC6pYxl8qeyRsQKZq0SUTQi7IYvmZ38rjMsVKTVBU6
	z1YOyD//U+/oJBicOkMw==
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609771a91.35.1797441405098;
        Wed, 16 Dec 2026 09:16:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609737a91.35.1797441404522;
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:09 +0530
Subject: [PATCH v4 1/7] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-1-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1tvgNRCqbT8q
 rMq43mdPRFnRayT+FWQXsk1aUtcazYeoVaiPeYMrGikJVWqWKTS0OyHvoHxEQqa8jJiyOtqFN1W
 mmAFyZ6ImisBDWjm1aNvPgj8ORiFoWVRwM8JmcK71PbY1lTE9VdSHStJunR8oxUtvO+vA5rOZ+M
 1yNnDA9JRm6wm3+Tk2ztpGVnwQ4qLmvsN2B71WusxekdjoU8q5Q1PrbP+KX0CnT3r2UpgvEbF2N
 tul2vTO+u9nMX1JJZ52w5y+NjMm1R7ry0H2fPDa5uSmsWe36Wy9XOGrhk+EIXEuaEIx7xKnkKTJ
 pWohgq9clq+DMhSSq264VjhinLknzZD+lQqpdUbHHgcQiUl77oQkqVuNIodNDHRDNQCJMmYaTkC
 ycsHxBGIJjTjeTxa4TH2dj5/h0HZnySKDs6Pv+YJlTR0Q4EylfNcPCNyT0dPN0MuMvSSy1rwIW3
 CI0jvhAWwvkf0x9PQ1g==
X-Proofpoint-ORIG-GUID: r3iiDdwGh65_-umPn2bnbqlFqKseKcjG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXxx56XdMYxiI2
 YiPp3rga/XXAIRShI9X98Jv7chhhRuCwery4BhjDqs1VUD6opElyyWfyar3U3Mmo0kS1GzWQuTB
 q8R5NEiktXcsWP8voX6YHPrItMq3xho=
X-Proofpoint-GUID: r3iiDdwGh65_-umPn2bnbqlFqKseKcjG
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22c77e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

