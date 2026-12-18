Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596599;
	b=oQ1EnJBaSmIP3gKVrVKEQmrOv5Ee6MSLI8uo0sXssTHHAUl56FLfhfGIQ1fToZ2Ty5br
	 QvpdXmOoFqwJLSZhNwkXqMeNj2/Fq7ida3WRrtqXuUke4gQJ6k25yNPs6Bf/xU85YVyKe
	 CbTqKTUYeJFa6pc690EEM9dxnqkZnheajq3fmlso882/GCUh4pf0bbDBAuN47VYCrSfzD
	 hXf5W9AdyyifOAnTQsgXDN14DuLd8H5vNV/Kf0FSe0fOp+syNeNSX3OuBRUmbLHS2FFvT
	 3TG1oOT7UKz25ZgTWfIUt97tbFf6FAQa9yX6geAjKIeWwF60tywH3RvAdLQCNEgPJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZAfWR0osVVe4RXcYFOe8SHCiAUc/Jw8tjSkQo0sJWoY=;
	b=J5KSkCfCwbDIg3skU8Obe9VGPoXbd19NLEOefP7AiKJBa0KsXc2gOXCHjVeAeu9EUQzl
	 2DnhXzvpqqqKWscBaFM4jJJiLAVu/agImZEpb0Vp2jkesIDRdHTUQ3qDJQyQhLjtrrdN5
	 G6jd34JpWV+F7wkwAD5cpFJvPaOJMEMfV/6HaLHgudypnsb6GZeDfpTad461tppSvyIHd
	 zAHzN/FQfnNlL5TixF+dep+NAsRy6xL3CBnG0pVcHsZpDoyiRuz2af2ZfMfJfK/x/hkau
	 rIu0h7VLPxZy+deEVFlvyUSMkza8JcsFba1Swg/zFNNJ4L2uGFgFj2avU2HjHBEmzkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KnSzF1+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j2fcRfOQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E376606A332
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 12:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E376606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KnSzF1+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j2fcRfOQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsoX2454446
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 12:23:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZAfWR0osVVe4RXcYFOe8SHCiAUc/Jw8tjSkQo0sJWoY=; b=KnSzF1+VFDDBirMd
	pl7yfDQfEYOQwaoZfDelZvt3vIopBuTGlkfpeHFJfSciJtpwz1zB+jbNwYiPLAu2
	qWIZbP15WuZ20eXoxs5EG/oeLr7Peu4oVHnGOfxqzzEU1N7Ruh1PjbzqLH5SQT0w
	GKcwIw3ESa89g7Mqqw+FLb1BvbLq81VsAeaVFHHrydscOOaOmNJ6w4+1+fSdNuxX
	e2zAF8FlgHnSTxuPfC18r+4jjKlcF8310wK7UQHhWZSEK0P/9VQBY8eQCW32DmCy
	Qq0E3LZJp5/6x34jEw+0piXwybcVcyW8ROTllpLvK8Xv6GwbgLgnxdR8HBpYfMsB
	sB5nig==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1f4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 12:23:18 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso20709455ad.2
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 04:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596597; x=1798201397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZAfWR0osVVe4RXcYFOe8SHCiAUc/Jw8tjSkQo0sJWoY=;
        b=j2fcRfOQrxluMTzhq2jtBpche1Gk3zCJMzuvYFMJMZYT+oxRKEwLvQeyIOPcLyMzwr
         7Vl8tSum4iSPngw5k08QInVRji11iH2BpmgEtvx9nVBAVYF7qsNCfqEWdprOtQNCIUvt
         wxng9MH7aURegaNni1rX77mRB2O2DTr7yCoMurUAfm6fgVPsIXVJ3U8FQcGCHuy+TP1S
         ZqTudGXxugj0kLm53OUiWJ0h1ctlKhb419ief0ZhacX1PZlFEUV5AEDcFTZNXD8rMox1
         nl8VW36G0ZoXEB9tOnxlxjbS1mLEtihZRUVf7Y+kW9VttDbfbipsNAhk7WcHCwfywFjH
         nKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596597; x=1798201397;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZAfWR0osVVe4RXcYFOe8SHCiAUc/Jw8tjSkQo0sJWoY=;
        b=fdZKY47WJ5+NQPs8h1Pg0vaCIqMzuldDPbBjFxlRKWFDxiCbkoQEfh7lmSlcKARSZc
         JJD4nsxL9EOHEbK3RAQfXnltAGbVinyMBubTOZSPS/jcOsrrV1ulycMKXv5N5pnfm5w9
         GKvL3nfDabmbVe4CqPFW/KXIKIqY2p8DgRzLMcAAWsyjG8WSUH0bLTzlT6Ez9zGuXDFM
         h2DvPXj4m/+AODZZkywqEhfZIvTi3Hitry3HXFu6cthOJymwTn0ZlH9Z9YKRVrTWxgTr
         tjfKuywPey8uZbcfFDlMhmUHPo0DaKaacNudRwgtSPSX/86wjiX4zCCqAgwzoirVhlAY
         KyUA==
X-Forwarded-Encrypted: i=1; AL+hErFHv3pmFBF6Nm0KwOjSv9vwy9bafd4KSMWCevJs/NTxLoME4rta/DwrA++foH8bjOIDROcDTuABU1YdiN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs3UD3OPml6MxEpO9+Wv9jfKsvlqP8AAqFxJXUrC2P8c5N7bfC
	LaYVHucvsTHno8BoyhbOvjm2YJfX0d7ai/P+Qm9wL4eirIG2FmJKA2cogljoIts//aMpy/V9ZUK
	Oiu45kSZv3juhlcu5MRk62njB8p3Yf13O1/5zV26iQdllENVQS58Af8XQfgyZWnZNUFo=
X-Gm-Gg: AZFdTZfALuKe8WUZ0sZISrFV47C61yEvp9jT9M86w4u2CSnqKBoG15WsfnyXGrCEdzh
	j6PS2YVU9vX79VXMlYI3gNIcRJ0nd8HCMlUEYSCaUzrfw08K5stWzx9PUsVGr8bnuTroOjZH7l6
	XyYwC7VTrICrLSg6r0I/sbp2G/HxzQxhhp3Di0/T4b8h1KYd0LoGS6qTV/dxlgsBRWl9IohJopT
	q7NUnZnShx6xONz3+IPE84gWAc9dfKyAxsVRP2ReFpRABOQAyJbM87R46Ts86J1RVDPTtJ04LXD
	fWCDfuNQhPmMAQwmpJrg9ssE0j6wTWSH0zkoAtVGlH2Rs2paQKR5/2B+Dsg7/x8HVbsd7+vqIzj
	6N+Vppq2yrBHK3dPjfM5FHZzGh2vzbEOwbiKxOnzxoih489G/P1+8SWS+dE0cjyxyB5fDrVaTkF
	61Qi5NFKhGjg==
X-Received: by 2002:a17:902:ea10:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f56b65f59emr16804815ad.30.1797596597105;
        Fri, 18 Dec 2026 04:23:17 -0800 (PST)
X-Received: by 2002:a17:902:ea10:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f56b65f59emr16804545ad.30.1797596596510;
        Fri, 18 Dec 2026 04:23:16 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55444715ad.2.2026.12.18.04.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:23:15 -0800 (PST)
Message-ID: <9ea2421b-5a94-4fb3-ac72-34b31f586ab2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:53:10 +0530
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] firmware: qcom: Add a TEE bus based ICE back-end
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com>
 <20261111-ice-migrate-tee-svc-v2-3-29d19f6c92ab@oss.qualcomm.com>
 <179757968833.13118.13801989760418265425.b4-review@b4>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <179757968833.13118.13801989760418265425.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: q1CB4QiBNkCo_rQyctOvuveUEUx73wHW
X-Proofpoint-ORIG-GUID: q1CB4QiBNkCo_rQyctOvuveUEUx73wHW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXzIuYDI2jN5to
 w+JZBRgvRk0SS5j1W29icF5TpOPQQKiKOeZ7iH6d/NRT24he0k8JpnUdiDEWX+xjAu+ZYqzSGlu
 IMqcoQ+m8fOV7Bj0Sbxh/I8l6516zfhECrABeygvXG+6M6Csr8D+rfkm+u2UDq4ZRY/bJ3ZiTJX
 wFurlccplSigAHPjcg35/w0cJSJjznz+pWYH0oUWJme7Btxr4/3t7iVWhn7YTA34XQUZVc40Etz
 7UMq2UR4tQBHo5oPtp8PAe4ampWFSwaZ8lfJlVxhG3VEE3LB5QyQpfJGV1uu2pPRrJpN2kNeN7n
 69NKQ9hnbS6kDqBXKwW9cPqkdSXZoV1do+aQ/yj9zx4cF5gNLfzlMFG104kmPCqCEKTDAaeYoHy
 WTDn/ZET0QpBrWvMN4U9uXg7b8oTnVp7KQ39a9d8+5EDXO/gVMdJV+lfZ3OI0H7M+HEd1CBgf8k
 R3vYFtYnspt1kK85mjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX1wf1vOckLN0J
 TxaQV3wolrnoweoQyc85z1+s5Nzf/jOEFmen5hldiq3zKXUEkwR17VF5UC3ekCR+6ZCq6rbc+jZ
 +lq+0E2Qh3ZWW09pHTewinipHCOjIqo=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2525b6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pEMZHuED1BQ7wfAE7g8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

Hi Sumit,

On 18-12-2026 01:11 pm, Sumit Garg wrote:
>> Add support for a TEE client driver which forwards calls from the Inline
>> Crypto Engine (ICE) driver to the OPTEE ICE Pseudo-TA.
>>
>> The ICE PTA supports both ICE Legacy and Standard modes. In Standard mode
>> Hardware Key Manager v1 is supported.
>>
>> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 93abbb315065..1d0896c4bc8f 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -23011,6 +23011,13 @@ F:	Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
>>  F:	drivers/soc/qcom/ice.c
>>  F:	include/soc/qcom/ice.h
>>  
>> +QUALCOMM INLINE CRYPTO ENGINE TEE SERVICE
>> +M:	Harshal Dev <harshal.dev@oss.qualcomm.com>
>> +L:	linux-arm-msm@vger.kernel.org
>> +L:	linux-crypto@vger.kernel.org
>> +S:	Maintained
>> +F:	drivers/firmware/qcom/qcom_ice_tee.c
>> +
>>  QUALCOMM INTERCONNECT BWMON DRIVER
>>  M:	Krzysztof Kozlowski <krzk@kernel.org>
>>  L:	linux-arm-msm@vger.kernel.org
>> diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
>> index 3ad22f8fc3e5..189ada7fdcd6 100644
>> --- a/drivers/firmware/qcom/Kconfig
>> +++ b/drivers/firmware/qcom/Kconfig
>> @@ -25,6 +25,15 @@ config QCOM_PAS_TEE
>>  	  Enable the generic Peripheral Authentication Service (PAS) provided
>>  	  by the firmware TEE implementation as the backend.
>>  
>> +config QCOM_ICE_TEE
>> +	tristate
>> +	depends on TEE
>> +	depends on !CPU_BIG_ENDIAN
>> +	default m if ARCH_QCOM
>> +	help
>> +	  Enable the generic Inline Crypto Engine (ICE) firmware service TEE
>> +	  implementation as a backend.
>> +
>>  config QCOM_SCM
>>  	tristate "Qualcomm PAS SCM interface driver" if ARCH_QCOM || COMPILE_TEST
>>  	select QCOM_PAS
>> diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
>> index 88ce74d74c3e..5ef64f17e6e5 100644
>> --- a/drivers/firmware/qcom/Makefile
>> +++ b/drivers/firmware/qcom/Makefile
>> @@ -11,3 +11,4 @@ obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
>>  obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
>>  obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
>>  obj-$(CONFIG_QCOM_PAS_TEE)	+= qcom_pas_tee.o
>> +obj-$(CONFIG_QCOM_ICE_TEE)     += qcom_ice_tee.o
>> diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom/qcom_ice_tee.c
>> new file mode 100644
>> index 000000000000..694aa05847f0
>> --- /dev/null
>> +++ b/drivers/firmware/qcom/qcom_ice_tee.c
>> @@ -0,0 +1,402 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include <linux/kernel.h>
>> +#include <linux/module.h>
>> +#include <linux/slab.h>
>> +#include <linux/tee_drv.h>
>> +#include <linux/uuid.h>
>> +#include <linux/firmware/qcom/qcom_ice_tee.h>
>> +
>> +#include <soc/qcom/ice.h>
>> +
>> +#define PTA_QCOM_ICE_INVALIDATE_KEY		0
>> +#define PTA_QCOM_ICE_SET_CONFIG_KEY		1
>> +#define PTA_QCOM_ICE_GENERATE_KEY		2
>> +#define PTA_QCOM_ICE_IMPORT_KEY			3
>> +#define PTA_QCOM_ICE_EXPORT_KEY			4
>> +#define PTA_QCOM_ICE_GET_RAW_SECRET		5
>> +#define PTA_QCOM_ICE_HAS_WRAPPED_KEY_SUPPORT	6
>> +
>> +#define TEE_NUM_PARAMS				4
>> +
>> +struct qcom_ice_tee_private {
>> +	struct device *dev;
> 
> This isn't used anywhere, drop it.
> 
>> +	struct tee_context *ctx;
>> +	u32 session_id;
>> +};
>> +
>> +static int qcom_ice_tee_invalidate_key(struct device *dev, u32 index)
>> +{
>> +	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
>> +	struct tee_ioctl_invoke_arg inv_arg = {
>> +		.func = PTA_QCOM_ICE_INVALIDATE_KEY,
>> +		.session = data->session_id,
>> +		.num_params = TEE_NUM_PARAMS,
>> +	};
>> +	struct tee_param param[TEE_NUM_PARAMS] = {
>> +		[0] = {
>> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>> +			.u.value.a = index,
>> +			.u.value.b = 0,
>> +		}
>> +	};
>> +	int ret;
>> +
>> +	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
>> +	if (ret < 0 || inv_arg.ret != 0)
>> +		ret = ret ?: -EINVAL;
>> +
>> +	return ret;
>> +}
>> +
>> +static int qcom_ice_tee_set_key(struct device *dev, u32 index,
>> +				const u8 *key, u32 key_size,
>> +				enum qcom_ice_cipher cipher,
>> +				u32 data_unit_size)
>> +{
>> +	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
>> +	struct tee_ioctl_invoke_arg inv_arg = {
>> +		.func = PTA_QCOM_ICE_SET_CONFIG_KEY,
>> +		.session = data->session_id,
>> +		.num_params = TEE_NUM_PARAMS,
>> +	};
>> +	struct tee_param param[TEE_NUM_PARAMS] = {
>> +		[0] = {
>> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>> +			.u.value.a = index,
>> +			.u.value.b = cipher,
>> +		},
>> +		[1] = {
>> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
>> +			.u.value.a = data_unit_size,
>> +		},
>> +		[2] = {
>> +			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
>> +		}
>> +	};
>> +	struct tee_shm *key_shm;
>> +	u8 *key_buf;
>> +	int ret;
>> +
>> +	key_shm = tee_shm_alloc_kernel_buf(data->ctx, key_size);
>> +	if (IS_ERR(key_shm))
>> +		return PTR_ERR(key_shm);
>> +
>> +	key_buf = tee_shm_get_va(key_shm, 0);
>> +	if (IS_ERR(key_buf)) {
>> +		ret = PTR_ERR(key_buf);
>> +		goto exit;
>> +	}
>> +
>> +	memcpy(key_buf, key, key_size);
>> +	param[2].u.memref.shm = key_shm;
>> +	param[2].u.memref.size = key_size;
>> +
>> +	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
>> +	memzero_explicit(key_buf, key_size);
>> +	if (ret < 0 || inv_arg.ret != 0) {
>> +		dev_err(dev,
>> +			"ICE set_key failed, idx=%u, ret=%d, err=0x%x\n",
>> +			index, ret, inv_arg.ret);
>> +		ret = ret ?: -EINVAL;
>> +	}
>> +exit:
>> +	tee_shm_free(key_shm);
>> +	return ret;
>> +}
>> +
>> +static int qcom_ice_tee_wrapped_key_call(struct device *dev, u32 cmd,
>> +					 const u8 *in, size_t in_size,
>> +					 u8 *out, size_t out_size)
>> +{
>> +	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
>> +	struct tee_ioctl_invoke_arg inv_arg = {
>> +		.func = cmd,
>> +		.session = data->session_id,
>> +		.num_params = TEE_NUM_PARAMS,
>> +	};
>> +	struct tee_param param[TEE_NUM_PARAMS] = { };
>> +	struct tee_shm *in_shm = NULL;
>> +	struct tee_shm *out_shm = NULL;
>> +	size_t out_buf_size;
>> +	u8 *buf;
>> +	int ret;
>> +
>> +	if (in && in_size) {
>> +		in_shm = tee_shm_alloc_kernel_buf(data->ctx, in_size);
>> +		if (IS_ERR(in_shm))
>> +			return PTR_ERR(in_shm);
>> +
>> +		buf = tee_shm_get_va(in_shm, 0);
>> +		if (IS_ERR(buf)) {
>> +			ret = PTR_ERR(buf);
>> +			goto exit;
>> +		}
>> +		memcpy(buf, in, in_size);
>> +
>> +		param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT;
>> +		param[0].u.memref.shm = in_shm;
>> +		param[0].u.memref.size = in_size;
>> +	}
>> +
>> +	if (out && out_size) {
>> +		out_shm = tee_shm_alloc_kernel_buf(data->ctx, out_size);
>> +		if (IS_ERR(out_shm)) {
>> +			ret = PTR_ERR(out_shm);
>> +			goto exit;
>> +		}
>> +
>> +		param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_OUTPUT;
>> +		param[1].u.memref.shm = out_shm;
>> +		param[1].u.memref.size = out_size;
>> +	}
>> +
>> +	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
>> +	if (ret < 0 || inv_arg.ret != 0) {
>> +		dev_err(dev,
>> +			"ICE cmd %u failed, ret=%d, err=0x%x\n",
>> +			cmd, ret, inv_arg.ret);
>> +		ret = ret ?: -EINVAL;
>> +		goto exit;
>> +	}
>> +
>> +	if (out && out_size) {
>> +		out_buf_size = param[1].u.memref.size;
>> +		if (out_size != out_buf_size) {
>> +			ret = -EINVAL;
>> +			goto exit;
>> +		}
>> +
>> +		buf = tee_shm_get_va(out_shm, 0);
>> +		if (IS_ERR(buf)) {
>> +			ret = PTR_ERR(buf);
>> +			goto exit;
>> +		}
>> +		memcpy(out, buf, out_buf_size);
>> +		memzero_explicit(buf, out_buf_size);
>> +	}
>> +exit:
>> +	if (in_shm && !IS_ERR(in_shm)) {
> 
> tee_shm_get_va() can't fail at offset 0 for a buffer allocated via
> tee_shm_alloc_kernel_buf(). Rather get the VA once right after each
> allocation and reuse it here, instead of looking it up again just for
> clearing.

Ack, will introduce separate in_buf and out_buf for storing VA once to
to avoid calling the tee_shm_get_va() again.

> Also, the output buffer is already cleared above on success,
> so it gets cleared twice.

Ack, will clean it only once on the exit path.

Regards,
Harshal

> 
> -Sumit
> 

