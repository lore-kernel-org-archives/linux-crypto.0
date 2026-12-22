Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921504;
	b=1f4IEXoA43L6baGhnNxrqVAhBnLirngsXcQajr5gVogD9IIfNAV0XS5yRC/jksAZa99D
	 O/7bA35/Z3gLKsYr5XvEkJZAkpxx75rKCOheU2embYIBf45kYPhJ8Pk+6DYZFmAVYEsxT
	 NB/bdEE3n7ZLtaqqyQKdsdo3+k31sO9Qi5c7d8PosRQiaIEzxpr2GesWXygopIoe/A8w8
	 0dmKgKqY2+3FEbjTj01FXq+J97gdBrYwcI3rlMgdBg0bYXX2v/4Qqe1JdzY/zhYki5xYd
	 fR9n0e79VqFn9pOY3Kh+kxiuMx52zMV7l3XEimTt218PjmqkjIU3nY5+sXL3RI8lVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
	b=lpypLHFoVSoFNvbvlxngz/444o8Z0yg8YPoc2Z+1qB1PrXmXjLA70Lh8aHF2ilJLO/cE
	 ZJxYsguVQ8Gph6i1WYRgIQ7UZtE6VTrM4tMYSmSJu739DpJO2FFrl+A9wNJ7qP+MvDhBC
	 hzAhCkOyLCqDy2/lHTK2/6cXZEbjnEbj5mNQqNYNDlYnVMnHk7LckmSFBqMVsa4llUw3E
	 HwQ2jjM7wO7OpAK5sAmfnpPX4g+hj8UZ+NBhzd5eNrLm2r4Nn2/JliCtdfYQC1ThNqSGO
	 PAMnUevLmtyxLtwWteEGW5d+SUk9iNmKKeH8FVAf1yyC+HQ+5nB7e6iMeQJC/j5PzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpyGaqHp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUD7bMB0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF35606A334
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF35606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mpyGaqHp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hUD7bMB0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VBTu1464804
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=; b=mpyGaqHpXdf6pzFQ
	P4o6lvty07LZcyIGGEObvHdtwS9bVqWz5FDEaitAp8N+T61J1VHpWqhTKxtT3buo
	dERVt5qIO0AdvfiIR4UQ14/i4KrKit+11Bl2r/ZpGoXLgKkQ1t4/TfvlSBx7VtVu
	BBi+FxvWsB6CTQjUswiuOfFGEqz8WzXgKw2yUAF1Me5sRqtO9GT15Ele5+o+EpJK
	MnwFRix3gEiCaqg8hV29KxLsyTaDATEBpcdZBVn/o3x1uE8CBjJA37FmGcXJg5NJ
	4TH7WZFIzbg1C1Z3By3ZMlUMnEv2V7MqUImlIe1KGGt5vgt9n24XSCb//oeSgqqd
	+xnhWw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s33ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:23 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71af31576so5742615ad.3
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 22:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921502; x=1798526302; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
        b=hUD7bMB0/Vh6fHKGZ5wlss1qtQ3ZKvY9sp8XoMON4lA9Yjr33M2KijOU4bSJ2rneSM
         Ji8piaPq/zQZOzsl3/M/C3otubobTQHHKVUyCitFhxwi7OQvm9msdTMkTY1fHVn7mE+L
         bwH9RcrX5lTjhO23hZs3rSFfn/2lUSgDOMH2jGBut7/oJJsZvpFo1ZG0qPi10zuOLHxi
         ERBYN2Hb9TyVNj9FUMxBdUuA3YaAR4vEQrON96jn3VtTph4JVKdW7IEtVA0C6UrMqYUu
         B6TtSPNv3/C0Td3Oadrk4OvLLozXiCEIwYHN0WkCLIYdFZu3b5q7mmlO2jvPz0h3hT5u
         Ocbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921502; x=1798526302;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgbf1jWxtTzAEV2HaPLnbfFJ48PCYIsnXlrcEcl6yJQ=;
        b=z5zYxahqm7HchHBBiOAH9EVIyDguG3ikM92Ta0tNVav3CngFH5rRYjze27TQyPhcei
         MJ4gl3bMdUeWDnEnAnP6uOeSyQ44wR3ZuT1y8UxH9vAWE5UZYDZzNJ9lwBJO8lJhpCXB
         lD6TqjtUe73WxHHN0yy94dlQuozpjazFuxyvnULL3fplvz6ZXsVU2SK4qolv++YlH5VB
         BPpA4XfHuqE5MCyTPP3NISq4js06ZRJUAhSvv23cvO53xGPnXAzwjWnKFOF+s41pLtCz
         682bLlGpIY8ZpE1i6RM7jKZasAoq5wXu5hsfzCo3bqD18ByElqt8y/QvUP4QXB8a6wyr
         fNzQ==
X-Forwarded-Encrypted: i=1; AL+hErG/XL6Z5RwVgwK0OsFDBVkw5F7wyUKZampf65cdSg4Fslfz6SQjYRvqSqEKxiRoBD2NgUNLniRP1tUoFZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp4Wb8DSCpZ2dnSMehbGXNKn/rOFp/cwSOi0L+V2XcKdnF3sl6
	0o2zTJvNXXzfy2QLuYDHXLJb5fujUICH1MGltUVIM4XE/XBgzxIDyc1vYalxyrV2aqgWNDFPznd
	sBLAcGaJKLJhdmkGquqbHuqExcjD+2utQ6WFuHs1ugMOOcYL7UptpiZY5wm0rOn5AZsg=
X-Gm-Gg: AZFdTZfAwbdRktv/XdPh42msUsPmlpfK45nlmTYKJdLixVC4jUhnUfUN8uOc6UbOgMU
	SwmH8tfnYHxO5Pt2ZDKjAk+coj1C9NivvFPYj8Qi+FkzBctABMIQmR+MjJ9qiQOxBrJKcclT5Tj
	SZhw1Ony+c3ro+MXn3nX1l3U5y0t08yhjmAWQ3YvjkdIMDYPXnPutumtWUoz84S7dTp3iKR2+mY
	la4a94ItpS9fgxDaxfYqtzfyMF1egqL5Bpt64FHXCm9aGEEKJVr/BABaQBL66WpAtR/22SOG7JJ
	8Ci5N7OMhL39CGGeEM85Vaj2Xy4LpilzKAWOAd/348U33DB2H7wClZbDgYBgyEP3DrmzuFq+kV8
	nl8tJtuQgoOyzazDq6bCyckcWg2suk4JCrsvyC3q0vDYpYqRp0VudAXkpn0VL/ctyY3DRPLyYOK
	L7y/tu0X/9Qw==
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f772385ad3mr10730565ad.50.1797921502334;
        Mon, 21 Dec 2026 22:38:22 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f0:3b78:29fa with SMTP id d9443c01a7336-2f772385ad3mr10730335ad.50.1797921501712;
        Mon, 21 Dec 2026 22:38:21 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:21 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:45 +0530
Subject: [PATCH v3 3/3] soc: qcom: ice: Migrate to the TZ agnostic ICE APIs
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
Message-Id: <20261222-ice-migrate-tee-svc-v3-3-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
To: Eric Biggers <ebiggers@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        op-tee@lists.trustedfirmware.org,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=9537;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=EjlceSuqD04/5eSxqqxz+Sub88LKRhu2ei/Qfb8injc=;
 b=cloyv9NCUh4ZE0rWkBRwJCW2P0/BlK5JozLFKfjCsqhNnsvguI9OhX2eeJv49qQwKBRO5UAh4
 IQB/I9csU4MB1h7We71BPsKyp4NZ9PuThtiaZOxknAVVtH3raseoqiu
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXzXQ8B5UkaImJ
 qRiAGKJ793IxBhsxTEc7LEmReQf3X2t/f77P57cMlEB21U5IPyuDrB3oscKWUOEUCd+yhZloH8o
 BuSwcImZbPmaotdymrnnq9pc1Jff9DRBY3W2JENu/9KMOs2gBgWoSX/cTCk+siDG0l8Vq01HFPp
 RSvtq9GyIoK2Qve/Uxb/oVkI2FioegLXPWGJaLMc6p5AwnQbYrWAGgc5Ya7W2aN2eNZ8oAQnNpM
 eCFgVrxf5GK/xwPLwQa78KOUVdWHdc+4OqMc3p9jZ3WfjHySynEuN7V6dsG7EHx/o7BSTggGYTI
 09gR73IbH7EQSgdKEHh9VN5u/Zsgb23EfXWNuhDvFRRfMc/OT+Zn4j/hlw0vdwvPzxbyxEjb2oP
 rswkO2bdlorfV0uvsHBjUnLRYjt5jkUV2WezM0tSwbH8Zc1XGuRrgRx3bKAKCbkB5K/gxxwXf//
 zzv2RgbS+Jyhyzmq4xQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXxd6GeAxiZ67E
 s+CpFpUN04BqHCbIaPHlnrJ9cD6qCLyKhZqtwC9xUVXQHkopER/A8TKDrQ4q5iENJeoU5eEdVsu
 X1o1q0dWx+dTIisE4DPkC1CpR3jCxrs=
X-Proofpoint-ORIG-GUID: KMMdlTCvse_m0YYGiMMOQ1imCOCXAoXZ
X-Proofpoint-GUID: KMMdlTCvse_m0YYGiMMOQ1imCOCXAoXZ
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a1adf cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=JszxondIUhNLW8R8cdcA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

Migrate the Inline Crypto Engine (ICE) driver to the TZ agnostic ICE APIs
which re-directs calls from the driver to either the SCM or the TEE bus
based back-end driver at runtime.

This makes the ICE driver agnostic of the TEE firmware (QTEE or OPTEE)
running on the Qualcomm platform.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig |   1 +
 drivers/soc/qcom/ice.c   | 142 ++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 122 insertions(+), 21 deletions(-)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index 535c8619197b..8dc75c252f52 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -296,6 +296,7 @@ endif
 config QCOM_INLINE_CRYPTO_ENGINE
 	tristate
 	select QCOM_SCM
+	select QCOM_ICE_TEE
 
 config QCOM_KRYO_L2_ACCESSORS
 	bool
diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index e256595b9826..2d6262e7b87c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -19,6 +19,7 @@
 #include <linux/xarray.h>
 
 #include <linux/firmware/qcom/qcom_scm.h>
+#include <linux/firmware/qcom/qcom_ice_tee.h>
 
 #include <soc/qcom/ice.h>
 
@@ -104,6 +105,11 @@ module_param_named(use_wrapped_keys, qcom_ice_use_wrapped_keys, bool, 0660);
 MODULE_PARM_DESC(use_wrapped_keys,
 		 "Support wrapped keys instead of raw keys, if available on the platform");
 
+enum qcom_ice_tz_intf {
+	ICE_TZ_SCM_INTERFACE = 0,
+	ICE_TZ_TEE_INTERFACE = 1,
+};
+
 struct qcom_ice {
 	struct device *dev;
 	void __iomem *base;
@@ -113,11 +119,104 @@ struct qcom_ice {
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
+	enum qcom_ice_tz_intf tz_intf;
 };
 
 static DEFINE_XARRAY(ice_handles);
 static DEFINE_MUTEX(ice_mutex);
 
+static bool qcom_ice_tz_is_available(void)
+{
+	return (qcom_scm_is_available() || qcom_ice_tee_is_available());
+}
+
+static bool qcom_ice_tz_svc_is_available(void)
+{
+	return (qcom_scm_ice_available() || qcom_ice_tee_svc_available());
+}
+
+static enum qcom_ice_tz_intf qcom_ice_get_tz_intf(void)
+{
+	if (qcom_ice_tee_is_available())
+		return ICE_TZ_TEE_INTERFACE;
+	else
+		return ICE_TZ_SCM_INTERFACE;
+}
+
+static int qcom_ice_tz_invalidate_key(struct qcom_ice *ice, u32 index)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_ice_invalidate_key(index);
+
+	return qcom_ice_tee_invalidate_key(index);
+}
+
+static int qcom_ice_tz_set_key(struct qcom_ice *ice, u32 index, const u8 *key,
+			       u32 key_size, enum qcom_ice_cipher cipher,
+			       u32 data_unit_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_ice_set_key(index, key, key_size,
+					    (enum qcom_scm_ice_cipher)cipher,
+					     data_unit_size);
+
+	return qcom_ice_tee_set_key(index, key, key_size, cipher,
+				    data_unit_size);
+}
+
+static bool qcom_ice_tz_has_wrapped_key_support(struct qcom_ice *ice)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_has_wrapped_key_support();
+
+	return qcom_ice_tee_has_wrapped_key_support();
+}
+
+static int qcom_ice_tz_derive_sw_secret(struct qcom_ice *ice, const u8 *eph_key,
+					size_t eph_key_size, u8 *sw_secret,
+					size_t sw_secret_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_derive_sw_secret(eph_key, eph_key_size,
+						 sw_secret, sw_secret_size);
+
+	return qcom_ice_tee_derive_sw_secret(eph_key, eph_key_size, sw_secret,
+					     sw_secret_size);
+}
+
+static int qcom_ice_tz_generate_key(struct qcom_ice *ice, u8 *lt_key,
+				    size_t lt_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_generate_ice_key(lt_key, lt_key_size);
+
+	return qcom_ice_tee_generate_key(lt_key, lt_key_size);
+}
+
+static int qcom_ice_tz_prepare_key(struct qcom_ice *ice, const u8 *lt_key,
+				   size_t lt_key_size, u8 *eph_key,
+				   size_t eph_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_prepare_ice_key(lt_key, lt_key_size,
+						eph_key, eph_key_size);
+
+	return qcom_ice_tee_prepare_key(lt_key, lt_key_size,
+					eph_key, eph_key_size);
+}
+
+static int qcom_ice_tz_import_key(struct qcom_ice *ice, const u8 *raw_key,
+				  size_t raw_key_size, u8 *lt_key,
+				  size_t lt_key_size)
+{
+	if (ice->tz_intf == ICE_TZ_SCM_INTERFACE)
+		return qcom_scm_import_ice_key(raw_key, raw_key_size,
+					       lt_key, lt_key_size);
+
+	return qcom_ice_tee_import_key(raw_key, raw_key_size,
+				       lt_key, lt_key_size);
+}
+
 static bool qcom_ice_check_supported(struct qcom_ice *ice)
 {
 	u32 regval = qcom_ice_readl(ice, QCOM_ICE_REG_VERSION);
@@ -176,7 +275,7 @@ static bool qcom_ice_check_supported(struct qcom_ice *ice)
 	 * advertise support for raw keys or wrapped keys, HWKM cannot be used
 	 * unconditionally.  A module parameter is used to opt into using it.
 	 */
-	if (ice->hwkm_version && qcom_scm_has_wrapped_key_support()) {
+	if (ice->hwkm_version && qcom_ice_tz_has_wrapped_key_support(ice)) {
 		if (qcom_ice_use_wrapped_keys) {
 			dev_info(dev, "Using HWKM. Supporting wrapped keys only.\n");
 			ice->use_hwkm = true;
@@ -352,7 +451,7 @@ static int qcom_ice_program_wrapped_key(struct qcom_ice *ice, unsigned int slot,
 	struct device *dev = ice->dev;
 	union crypto_cfg cfg = {
 		.dusize = bkey->crypto_cfg.data_unit_size / 512,
-		.capidx = QCOM_SCM_ICE_CIPHER_AES_256_XTS,
+		.capidx = QCOM_ICE_CIPHER_AES_256_XTS,
 		.cfge = QCOM_ICE_HWKM_CFG_ENABLE_VAL,
 	};
 	int err;
@@ -370,11 +469,11 @@ static int qcom_ice_program_wrapped_key(struct qcom_ice *ice, unsigned int slot,
 	qcom_ice_writel(ice, 0x0, QCOM_ICE_REG_CRYPTOCFG(slot));
 
 	/* Call into TrustZone to program the wrapped key using HWKM. */
-	err = qcom_scm_ice_set_key(translate_hwkm_slot(ice, slot), bkey->bytes,
-				   bkey->size, cfg.capidx, cfg.dusize);
+	err = qcom_ice_tz_set_key(ice, translate_hwkm_slot(ice, slot),
+				  bkey->bytes, bkey->size, cfg.capidx, cfg.dusize);
 	if (err) {
 		dev_err_ratelimited(dev,
-				    "qcom_scm_ice_set_key failed; err=%d, slot=%u\n",
+				    "qcom_ice_tz_set_key failed; err=%d, slot=%u\n",
 				    err, slot);
 		return err;
 	}
@@ -422,9 +521,9 @@ int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 	for (i = 0; i < ARRAY_SIZE(key.words); i++)
 		__cpu_to_be32s(&key.words[i]);
 
-	err = qcom_scm_ice_set_key(slot, key.bytes, AES_256_XTS_KEY_SIZE,
-				   QCOM_SCM_ICE_CIPHER_AES_256_XTS,
-				   blk_key->crypto_cfg.data_unit_size / 512);
+	err = qcom_ice_tz_set_key(ice, slot, key.bytes, AES_256_XTS_KEY_SIZE,
+				  QCOM_ICE_CIPHER_AES_256_XTS,
+				  blk_key->crypto_cfg.data_unit_size / 512);
 
 	memzero_explicit(&key, sizeof(key));
 
@@ -436,7 +535,7 @@ int qcom_ice_evict_key(struct qcom_ice *ice, int slot)
 {
 	if (ice->hwkm_init_complete)
 		slot = translate_hwkm_slot(ice, slot);
-	return qcom_scm_ice_invalidate_key(slot);
+	return qcom_ice_tz_invalidate_key(ice, slot);
 }
 EXPORT_SYMBOL_GPL(qcom_ice_evict_key);
 
@@ -473,9 +572,9 @@ int qcom_ice_derive_sw_secret(struct qcom_ice *ice,
 			      const u8 *eph_key, size_t eph_key_size,
 			      u8 sw_secret[BLK_CRYPTO_SW_SECRET_SIZE])
 {
-	int err = qcom_scm_derive_sw_secret(eph_key, eph_key_size,
-					    sw_secret,
-					    BLK_CRYPTO_SW_SECRET_SIZE);
+	int err = qcom_ice_tz_derive_sw_secret(ice, eph_key, eph_key_size,
+					       sw_secret,
+					       BLK_CRYPTO_SW_SECRET_SIZE);
 	if (err == -EIO || err == -EINVAL)
 		err = -EBADMSG; /* probably invalid key */
 	return err;
@@ -496,8 +595,8 @@ int qcom_ice_generate_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_generate_ice_key(lt_key,
-					QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_generate_key(ice, lt_key,
+				       QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err)
 		return err;
 
@@ -523,8 +622,8 @@ int qcom_ice_prepare_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_prepare_ice_key(lt_key, lt_key_size,
-				       eph_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_prepare_key(ice, lt_key, lt_key_size,
+				      eph_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err == -EIO || err == -EINVAL)
 		err = -EBADMSG; /* probably invalid key */
 	if (err)
@@ -551,8 +650,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 {
 	int err;
 
-	err = qcom_scm_import_ice_key(raw_key, raw_key_size,
-				      lt_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
+	err = qcom_ice_tz_import_key(ice, raw_key, raw_key_size,
+				     lt_key, QCOM_ICE_HWKM_WRAPPED_KEY_SIZE(ice->hwkm_version));
 	if (err)
 		return err;
 
@@ -565,11 +664,11 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 {
 	struct qcom_ice *engine;
 
-	if (!qcom_scm_is_available())
+	if (!qcom_ice_tz_is_available())
 		return ERR_PTR(-EPROBE_DEFER);
 
-	if (!qcom_scm_ice_available()) {
-		dev_warn(dev, "ICE SCM interface not found\n");
+	if (!qcom_ice_tz_svc_is_available()) {
+		dev_warn(dev, "ICE firmware service interface not found\n");
 		return ERR_PTR(-EOPNOTSUPP);
 	}
 
@@ -579,6 +678,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->tz_intf = qcom_ice_get_tz_intf();
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,

-- 
2.34.1

