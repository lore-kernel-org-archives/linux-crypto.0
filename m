Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921493;
	b=pFMCh2Bxy95lyWUoF51nk+EaQYpV17k9qAbq2lUfJFsqX5Fx5aaCcNdO/1evtD4VCPFH
	 KNFbq9lfTavHIuAeHIMif22Mv/oehJVMipEKYG1RaHgW0TiG4oMR/ZkzRClRQ6kG3EuX6
	 +mo5Hq38McFiwB/OU3Y+krowdtL6KrJZ6NGMCqVm2DxTIM9kf+SgxOREEgE3SLSEUSaqt
	 ULY7ftEaAumKsa4paciW7DWeBkLUvfcBTpW6OtFlO5sD8s/qGDJCT+yrNIbCtSG+5zZ8J
	 dvlWqip+UzxbaPmp2wEGpS8Bs6gZ2gkM0zO8NW65f6zePSRNKQvHlOUb160DlQnfgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
	b=S4IoTOL3fPFbPZL6VaJ1Viig0h32/Ddl+jJx5J2tTKb+RbxQy9estR/GjDXCmZJe2VFJ
	 XjwGHK6sBueCxlgPFkCza4j1zR+Wx8MCpKJxox7mlwz3augYlVWirYEwt5VppuK67L/hS
	 JLXMsgJTFZUgteOfKr16OtSPwVGBHSwTgrxt5B0En1KTr20ovhpV8jTXHEDLMr4M2YTjZ
	 10/E016chMiQTtN6T0j5j6UmYLgSLiGzgLc6B1qIFon49yd80Zjjco8ACr3kiqXX6tyhs
	 bdK7aysN266YgJaMzfR67one5ReElSV1kid45NTypGNAiq8W20suNfMZmTLj49+iepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaF2AMIK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A94606A334
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A94606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jGQbSh3h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaF2AMIK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VBht3700091
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=; b=jGQbSh3hJq6vsDcN
	VXnGIiN5LYDJ75v6XetSzJzhVa5bfrGXuzncvNrhlJcaXi4CcNe/q7ZMU2+Mu5ZO
	IJOZDqb6I2JIDlPZqgpbX9AP+7ls4xIYvmci0GGqOQzv344SkGYKJzGe5d7IpW4b
	slZMy7j6HJoBwCkI2FtAaMrIZP6zOKWZ0oekHFcoP4duI1DHoZJ7HfC5PQOzgTRp
	yzRAYra9nz85aHzdg2l9aCeF1JOWj5fzCB6dwPDG1RjFs92iHiJAcmVD+MFhliRE
	py1vlufWsxv+wuiAXxMDuyL4OCXgch2z4XMWwQx1etJfsFZ1Yq2ZkFWW5rMogAp0
	25jC+A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pk2q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:38:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f76729f505so5974705ad.2
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 22:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921491; x=1798526291; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=DaF2AMIKJPhJn/1+vtIcCbU3IhtXzb0qCcVs4YwHuhtZXXzhoGMSmJDA835RAnUkAn
         GDkatxwseNFeURZKgAKgtBClaNNR5lCIM/dcjy1uEZAClDYKqDBRotHT5tHj9c5i+dIf
         vKpxk8xLayT3mSGVp1X7p2yXsxuyqOdgZiApVGsLslwWg7nNnF5mw0fUgocEm50dmbf4
         RGz4om/BBaGbja6UG/zJcQd7T+ve/pEVYsmAXIIXjLW72XTLJjQP7XdjnRv7eLSWaCb8
         D8jtLRrxItl+WMsf4gctjXDVlWb0pQsSWCeknYVlveOH2FKw5+Tp13YBBkCkYAdSOwO1
         yoAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921491; x=1798526291;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w225f6RPgJiWJ1Mei6wEHfVDQHyH1ZIEFn9JNFNQhbM=;
        b=I4DB9+/gIorAo7tJQztu4boD1EGaC01Xb4kojlBoQSjY97NvrQRgugl387EgyYSYZ4
         ACw5e8zidqWtoBcgJ10cfKNgsD8lc0vlH+VoUQH6esh8Vt2W9lmBLk25mEZiVwanzczA
         6dm1CAWBWIZ02+5mxwlqphWZN93jxifFgqvKMetHPm22zMmtakCdWJ4mjmWFAQEzOv8A
         AFZUdxIteucinqVuWzJFAnMiLxOfJLqVnLUjm0ivJxCuK9c1C/RjApeAtWfYvnJSVewO
         qVDYPl/wQr/N0N7+CcjPPA0MBQ7s3jcM4SicF9RTdtI2IkE5eloeEbai8YJMSK8+1FTF
         JLfw==
X-Forwarded-Encrypted: i=1; AL+hErGOWZwKhDUq2mfE0miZWFbEa3iFPLnFAhYFta+uK8b0tP5CMWIZihVby/4NHov4uA37S7izJ5NkPfeCDpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4hs3X6etyIXGm7kiYxj+S/XYbuD1eLuGfBFW09+D5euKLg/il
	xMYxF1OYhu5oQP2deACxJVP//duDLo3us+OeWH8dphn5pwL+Wnv+49CvzfZ3PLwBqzJsn8u4L7X
	T0I4gyQT2DFY7JX96Tc5kuUZ4qNL4Gi/S6vWKVt8/y6Sz4QQjzAGxvWaE7cqWS/nt47U=
X-Gm-Gg: AZFdTZd+h1OH4lhT3LOYP/NKlqOm4dRzzzloYtlIS5o02heicNAJBoXvk640IZyucYB
	nsAk2GJWYU0daJy+pJMAa/RaZ9scn1a9FwPnVBCiS3TNHkIOBKuRoggTVrzqZoX0yi0poMz7OQ/
	EWZ47Ysu5u83hTaSYCmjPeGxW9JEMISIYFwKr/HRCJfgMViirTh7L/ALrcyBCawGKUSwpMXQMq6
	2p0+MgrEYti5sPCgTz3Qbx0z4l2mX5r2t6vkIh3BnlS0oq1ygSPaUQmDfYAgx7QAXLrkRgSzIE9
	thCz/zvFBM2UQjwn5Ma7r3I/meRWfhYhSjvyb9WXN1WN2U2dMgu6noM/00fpuWTWV9dUaHgti5L
	drV/a+1tKd28lqXhFjzys0jL0nK9FUW8VS9k7iaz78gg8qnZGNOjIEUqe4vyoOZ9uQ0i4aJ5zZ3
	qip5J5nLfkRg==
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439615ad.32.1797921491490;
        Mon, 21 Dec 2026 22:38:11 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2f7:5d21:28e4 with SMTP id d9443c01a7336-2f7722fcef1mr8439235ad.32.1797921490957;
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm60286555ad.67.2026.12.21.22.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:38:10 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:07:43 +0530
Subject: [PATCH v3 1/3] drivers: tee: Add tee_find_device() to check for a
 TEE dev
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
Message-Id: <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797921479; l=2261;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=h0KjNoWhKFdMAJLrCv1zyLh/gWaCKTMv1sz2o3E1Ago=;
 b=apqI23X2SVZ9+M8A+ttaSq5YBDVyFQKLVyzVwDjzRtKOC1kHelynpGf9RP1QdE/TvwP/zR+/Z
 YvgROCRzc1bBZo+i4RJIFcrUR5DfibuWA8zkzVDZ3yvGhd1AJneFOdL
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a1ad4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=r8AsWDEhhASc3DpKGSEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX7jDLWSXECTcG
 KVOKecVaCVsJoVT2MCdo90fgs4//dT1VZDVA3VywL6zeX/pljWBKM2p8E+ZvLGhuSlhw0Y6FUf4
 viDq6SSi73cydwS0Ho+uO9H1823LEVE=
X-Proofpoint-GUID: 4g5Z9YgtW7bWS8R2JqTn9aI_JpeXuM3j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3W0RwUvLT6ma
 RW5pXi+X2jamSQQ+dLtbaMX8ApShoittEVPF2i1grVnvZ1Ai273Z7orPMutmOziRI2qhECjWKal
 7QPDuS6/WUA5e1VqQ2ho2GUGzWUgXRD48w8Z0Vv4q3VmRyeUgP2K0iaAW3+j6kEcK0G1QHV039j
 xeLtoniOKe1C0ubn/dsP3u/e0oWqUAbP5h+IOi0m2fsiB8IACXshcYmq9L9Jij55x5kuHGEBtST
 2SFVw+f9fMI1QSNOev48f9E8sLwgTPfw1LWsSEdIedaYhxGO78/w6kLva8wE1yEiEORlCvoi532
 km2aNc8lMN8cKYBVq57IRENqZ6901DD057WWxLf9pmWb4y59BLgTEMTpvkCbWjmTQ3W7JyFL6jz
 rWCSsehCC9F1U7MDEM3aDmBFeuFfFy0XkdaKRL5YwCW/cnPPc9YC1SMliNr1IbF70qS1xvEYf7E
 y09W50hwIjRzbo/lw1Q==
X-Proofpoint-ORIG-GUID: 4g5Z9YgtW7bWS8R2JqTn9aI_JpeXuM3j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

Add tee_find_device() to check for the presence of a particular TEE device
registered with the TEE subsystem.

Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/tee/tee_core.c  | 18 ++++++++++++++++++
 include/linux/tee_drv.h | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index 1aac50c7c1de..e28eb22b4d49 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -1354,6 +1354,24 @@ tee_client_open_context(struct tee_context *start,
 }
 EXPORT_SYMBOL_GPL(tee_client_open_context);
 
+struct tee_device *tee_find_device(int (*match)(struct tee_ioctl_version_data *,
+						const void *))
+{
+	struct tee_ioctl_version_data v;
+	struct match_dev_data match_data = { &v, NULL, match };
+	struct device *dev;
+
+	if (!match)
+		return NULL;
+
+	dev = class_find_device(&tee_class, NULL, &match_data, match_dev);
+	if (!dev)
+		return NULL;
+
+	return container_of(dev, struct tee_device, dev);
+}
+EXPORT_SYMBOL_GPL(tee_find_device);
+
 void tee_client_close_context(struct tee_context *ctx)
 {
 	teedev_close_context(ctx);
diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
index f3c5e106d853..f592c07b7894 100644
--- a/include/linux/tee_drv.h
+++ b/include/linux/tee_drv.h
@@ -215,6 +215,23 @@ tee_client_open_context(struct tee_context *start,
 				     const void *),
 			const void *data, struct tee_ioctl_version_data *vers);
 
+/**
+ * tee_find_device() - Find a TEE device matching a predicate
+ * @match: function to check TEE device version/capabilities
+ *
+ * This function searches the TEE class and returns the first TEE device for
+ * which @match() returns true.
+ *
+ * On success, the returned device has an active reference from
+ * class_find_device(). The caller must drop that reference with
+ * put_device(&teedev->dev) when the device is no longer needed.
+ *
+ * Returns a pointer to a matching struct tee_device, or %NULL if none is
+ * found.
+ */
+struct tee_device *
+tee_find_device(int (*match)(struct tee_ioctl_version_data *, const void *));
+
 /**
  * tee_client_close_context() - Close a TEE context
  * @ctx:	TEE context to close

-- 
2.34.1

