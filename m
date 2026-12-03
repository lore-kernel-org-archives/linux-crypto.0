Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300592;
	b=kV0ceQJqGyNbHxRUum5DQnUP4BM8AHU4Nqet4eigU57vaQqory/D485M6Zaz3rC8onxM
	 pB2kgP4Lo1zF4n0/USuWyBPhjnwL3MSeuYu6VfwjtuJQpvOQMqdWyyv7ypxCOL0BzIdFi
	 Cbpx60qE4jbi2zBg4qZ3y68dmPaJbcg5VI8j2/fBq3zSzhfl9KT6pnbcSCk0U8Rs+BCHk
	 6svq4iUkKrkR/xH8byiQEr9QB0qlADqHQpW3s/CU/kFNUCy9jD0B9xWRNaWUEAzySWXPi
	 oEm3b0qRrCEiOtUfdaSC/ql2Xqzm0r4CqVs5Ym1uZpvH7UUuD6B+I4SnhleVx/E447g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=;
	b=ushPp4MmzUMb6VqJYJ4oAlo7rr8PN7vRFozN/PxhkM4AEmuVvuZs3vBwBiufjyhZlCxo
	 I0eawKoT9bxolHYSZMrgbswYG/74j57OKNPWVL2gTyK0byEwlgARGtg8/KaTmBErkObQM
	 7w0Wu2FO730EUGEbj0HHpV5eH1viSsVfUwBbJjZBIyTZV20eqVfcNPuVbN/8h8zjOQSnH
	 WkAinr2tmaXWobDIiL4SdvJqQaZ4zX39zjrZ56eZz1VANbtFLQ5PaXixFUHa6LM04/QLS
	 xmiNc6eAyS4E0ejnvnnJXssd+OcrjP1oF8iCx6x4j+7BWIaENs3wjy8/1WKY320VBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f3sQPvTp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acOuXjIM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130DA606A687
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 12:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130DA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f3sQPvTp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acOuXjIM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGOGw3707906
	for <linux-crypto@vger.kernel.org>; Thu, 3 Dec 2026 12:23:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=; b=f3sQPvTp3OydA6FX
	Xxfy9ZLkbCr2/NeDi2/rocAjKZD5jz66AT02/43irIPH+Fp16wzOiSN60wgBwpJf
	5ZJKR/8RNlViMXf4EEHldW/CqTFs7wfNEpaMmi+MNyCVlWVPmd1dX/m1LWWGMNP0
	h73d5sUL/NtS2u4MIu6dfeZ5xa11gjT4qQE2lNoLRRzgf+FFPNWnmOCVhc6p7Oib
	3pDRL8O4ACWkgkEymFskraFbpm9wnirsF+kKpK8Rog9ckNpyODvYDpIVA/7OS+ZU
	jF7/m97w2VE+QlIjBy24Rht04U2d43ebxwtQQJzO7OCo0r3kmIH1cj+RRHzTKBOY
	2MrcSA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rspe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 12:23:10 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so5444848a91.3
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 04:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300590; x=1796905390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=;
        b=acOuXjIMJZ1PaWDl5TNdNNmG829uP+zODH+fSs/+XrHe6ghJk5KL8bDKdFICHZf9JZ
         jW+/XCPd4hxDyhK7VoexSytmKXMjZiUCnjMGhCgr1n/apgEIed3G0NF5w6Z7asRCHuSB
         GwFGYHxT9IUpOxnPzM7dv0MAqBzQcTpmyMmBfoHtAL5bEnMLIW3LeXD2apXcI+uatasB
         GWxk4+pP/63Dvp58jfd3TOsnw4YrAWyLw5bbiHXw+RcbIPYSn93/MK+70ZdplaZKG/Jf
         aorxatQHQI5wmfFLRxK/LMJ2iznOYSqAuwDtn0ToMF4L7tDa1J6ajvroC49QkkLGU9hz
         X3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300590; x=1796905390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xD7HdFGParrgV54yLYp33xNog3vH236Fr3L4ZbQ5oO8=;
        b=ZsYeOd7N02kPLjupPuC4dkdzadCakZWdLthBzjRaOQp+TuCyqqTLD5W0cXrUbty+sk
         2gxYiVXcuFsBB7Y4oRHbiC6e4N1yygzEVBIb9SKxvaFVD6pg+crRG0iSJSpaiwBFXllK
         Kr0GxI6ipTTHalIMy1dWVhdOAdLlflHDUtArOb4uL29ogTZFUfj0aN90DgYzJXq3QPJp
         qLzh68sOP+QTsVn+oM3bV7hmfIaeBf8HW85d579Kas/PChyG2yhglM2aDVVf08azVEym
         5to4ynxKJBVHGJ8Yjvxxbxi3qDODbr5lSUWEioO7CIyKwgRJqZ+jHCSHWIX6kjRb+IBW
         tcvA==
X-Forwarded-Encrypted: i=1; AL+hErGBEbaTtDWtIUvDzGvAX6XtSNedkSQv446NgMWgALDXonJqG40QGM0Dlo4t+mwaa6IIr+TZWkBFYQhSpu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gSTLjV0untBFo/BmQO1B2zzE6BRrr18ldmjR/SKP7yfNgWzzH
	4oTeuRy6mVOLFhLOUeqTT0s17QxwaHcPh99JARAc5jmUoCPIYwp77i/ILrWI1f4DbKQ23Is3/Mc
	KTWwUUGegGgDXML08eL+IXDUiTCwPcFru1zdiK5PuBZzUmqD3AcpNGqYJEW22z+kYGfM=
X-Gm-Gg: AZFdTZcF+uNy9oLbbtkBp+vFNvSSxQYyccxKVm7CyFmJnwPjS7FWECIDNki6bWW5RqD
	xnwQRr3HHY6Hd+ng5lpXBrG1fmLiuSjO5XJBqr28nDpeZ1ruGXAsUPWMvqfd3YYnBmQlemUcixV
	vv5LITZD8YCnrDJ9FC7XoU1mV9jzm4shCGteyxDf3kCMqaiNTjyDGK2FxUaqDW/bWsHhb7VbJX/
	Pi26XWbSGPuL4zeZkJah7BAnOqWBuLQip5Y6jC9ZNSeucKCTF15PH1E63SCIzR/1FTzVmktNhZy
	I+DIiDmHnE9CaE7VpgvoEraWOyJ/fzfeNXzhiiK8m7f9eICL80TvkICXgZSwArxT6wtoJFoQm70
	yCe5FSvxgunNk+x0kj7FcV4B3B0k1t1WQCG5WUlXtCBhaCT0y2HPCZ1SPXNGLclvcsXTC9Wd/tr
	X+m+/KnA==
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr40942487a91.26.1796300589420;
        Thu, 03 Dec 2026 04:23:09 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr40942446a91.26.1796300588908;
        Thu, 03 Dec 2026 04:23:08 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:08 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:25 +0530
Subject: [PATCH v3 4/6] soc: qcom: ice: Add runtime PM support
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-4-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-GUID: gsi_ivSmXGFpYrJY0a-PWJv2Hh-tnVP8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX2n+1+s1528iT
 p9qw5jU7sjxw4E7OYkBQ/uCtdAeFbVXyBe/oJZfrKm7Twfiu6u+OnxEaQ5OTNeUwEP57UtOUVwd
 uOp+TQkLwUIllVzquGswgZrDQw3z10v8k+PwYwcLnpHHCcLpgLTSXZYveBwUIqFrz+UGI1Hz9Re
 HbYWPrKRt04DxNdsHG/aZXSn2R+U525QU7Wf2EOcUb+B3WPUrDQxNz5vsF/c3MoXkxcJsO7bKRl
 EcuqPaHfVa3e9PmyM7xEa9uBXxeinTV/tqpYXy9JHNHBsafYiZ882IxrU3NKk3/u+1zCF+CEk6k
 eWjTh+5rk1l7gHJ6D72OsxD1NXXAqq5tBcl+c6occbe/TbyecGtNB0SCnf6lo1l2BYL027rTWLA
 B4mFYqCdlWcuNcwruZBy+bKVzXWAq+mF809Sd3T8oYsuUsRIYwvJN3FOmwioU//0obL2zkceg55
 y2o4RgJYzg8emCVuH+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3uOFnCI1v8Ns
 G7IhW4nryp5WiQNY7IhH5gWUhMCZ2BN+vJFKwl+NGDnUY31wvslrKnP1rk1Qsnn+YUq5zpF+YUl
 riirGhNVMfj7iFFGRBOdqjVvPYVLbo4=
X-Proofpoint-ORIG-GUID: gsi_ivSmXGFpYrJY0a-PWJv2Hh-tnVP8
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b115f2e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=imgcadgUv0ZqNOYUEoUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

Ice driver currently enables its clocks during probe and keeps them
prepared/enabled even after probe is complete. On targets where ICE
exists as separate DT node and storage consumers reference it through
"qcom,ice", leaves ICE clock voted while the system is idle.

To mitigate this, add runtime PM callbacks to gate the core and iface
clocks. During probe, enable the clocks to read the ICE version/fuse
state, and then disable clocks and mark runtime PM state as suspended.

For legacy binding, keep clock ownership with the storage consumer dev
as it created the ICE instance.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 73 ++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 11 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index beeaa6708206..ea4a79c98b23 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -16,6 +16,7 @@
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/xarray.h>
 
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -316,7 +317,7 @@ int qcom_ice_enable(struct qcom_ice *ice)
 }
 EXPORT_SYMBOL_GPL(qcom_ice_enable);
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_enable_clocks(struct qcom_ice *ice)
 {
 	struct device *dev = ice->dev;
 	int err;
@@ -333,6 +334,24 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
+
+	return 0;
+}
+
+static void qcom_ice_disable_clocks(struct qcom_ice *ice)
+{
+	clk_disable_unprepare(ice->iface_clk);
+	clk_disable_unprepare(ice->core_clk);
+}
+
+int qcom_ice_resume(struct qcom_ice *ice)
+{
+	int err;
+
+	err = qcom_ice_enable_clocks(ice);
+	if (err)
+		return err;
+
 	qcom_ice_hwkm_init(ice);
 
 	err = qcom_ice_wait_bist_status(ice);
@@ -348,14 +367,23 @@ EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
 int qcom_ice_suspend(struct qcom_ice *ice)
 {
-	clk_disable_unprepare(ice->iface_clk);
-	clk_disable_unprepare(ice->core_clk);
 	ice->hwkm_init_complete = false;
+	qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_suspend);
 
+static int qcom_ice_runtime_resume(struct device *dev)
+{
+	return qcom_ice_resume(dev_get_drvdata(dev));
+}
+
+static int qcom_ice_runtime_suspend(struct device *dev)
+{
+	return qcom_ice_suspend(dev_get_drvdata(dev));
+}
+
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
 	return ice->hwkm_version == QCOM_ICE_HWKM_V1 ? slot : slot * 2;
@@ -579,6 +607,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 					void __iomem *base)
 {
 	struct qcom_ice *engine;
+	int err;
 
 	if (!qcom_scm_is_available())
 		return ERR_PTR(-EPROBE_DEFER);
@@ -599,25 +628,31 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 	 * Legacy DT binding uses different clk names for each consumer,
 	 * so lets try those first. If none of those are a match, it means
 	 * the we only have one clock and it is part of the dedicated DT node.
-	 * Also, enable the clock before we check what HW version the driver
-	 * supports.
 	 */
-	engine->core_clk = devm_clk_get_optional_enabled(dev, "ice_core_clk");
+	engine->core_clk = devm_clk_get_optional(dev, "ice_core_clk");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_optional_enabled(dev, "ice");
+		engine->core_clk = devm_clk_get_optional(dev, "ice");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_optional_enabled(dev, "core");
+		engine->core_clk = devm_clk_get_optional(dev, "core");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_enabled(dev, NULL);
+		engine->core_clk = devm_clk_get(dev, NULL);
 	if (IS_ERR(engine->core_clk))
 		return ERR_CAST(engine->core_clk);
 
-	engine->iface_clk = devm_clk_get_optional_enabled(dev, "iface");
+	engine->iface_clk = devm_clk_get_optional(dev, "iface");
 	if (IS_ERR(engine->iface_clk))
 		return ERR_CAST(engine->iface_clk);
 
-	if (!qcom_ice_check_supported(engine))
+	err = qcom_ice_enable_clocks(engine);
+	if (err)
+		return ERR_PTR(err);
+
+	if (!qcom_ice_check_supported(engine)) {
+		qcom_ice_disable_clocks(engine);
 		return ERR_PTR(-EOPNOTSUPP);
+	}
+
+	qcom_ice_disable_clocks(engine);
 
 	dev_dbg(dev, "Registered Qualcomm Inline Crypto Engine\n");
 
@@ -753,6 +788,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 	unsigned long phandle = pdev->dev.of_node->phandle;
 	struct qcom_ice *engine;
 	void __iomem *base;
+	int err;
 
 	guard(mutex)(&ice_mutex);
 
@@ -771,6 +807,15 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(engine);
 	}
 
+	platform_set_drvdata(pdev, engine);
+	pm_runtime_set_suspended(&pdev->dev);
+
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err) {
+		xa_store(&ice_handles, phandle, ERR_PTR(err), GFP_KERNEL);
+		return err;
+	}
+
 	xa_store(&ice_handles, phandle, engine, GFP_KERNEL);
 
 	return 0;
@@ -790,12 +835,18 @@ static const struct of_device_id qcom_ice_of_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_ice_of_match_table);
 
+static const struct dev_pm_ops qcom_ice_pm_ops = {
+	RUNTIME_PM_OPS(qcom_ice_runtime_suspend, qcom_ice_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+};
+
 static struct platform_driver qcom_ice_driver = {
 	.probe	= qcom_ice_probe,
 	.remove	= qcom_ice_remove,
 	.driver = {
 		.name = "qcom-ice",
 		.of_match_table = qcom_ice_of_match_table,
+		.pm = pm_ptr(&qcom_ice_pm_ops),
 	},
 };
 

-- 
2.34.1

