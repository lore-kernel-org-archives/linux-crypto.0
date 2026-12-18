Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590731;
	b=W6Zsh/X/I5RBgR9oSjIjekKv8pw2lx5fiEgFfeqzEwgJ7sLItIEd3uTef806zjTszBB0
	 jC5IpZNSN6693vMWCpBCPXWBRHD7xIR9qjyq66D7W+6V8VRCd1Txvwh20TJ1BaYxW3vyD
	 qdWxybRrbQ+zVobfXV4uGlwbyMhqLSEcCBMAusLRukjDHQqfqL1LlDqbGoV4qZP6emwhk
	 ghj+d+eqN949cX/wiiEcnyNrWsInlyZBu+uPYHiFqXGJJC4AEZ39DiK/lDlSs68D4DmVR
	 KaqeYr3vYma9ofwLNniaKJGlgEGeUR9g8UbOp4z3+5+jPoC9nCdZYcI5+2dhhrNCAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=;
	b=QqrKsJSkU/ygptEZGxOvdeaXLrr9dOKiSJENt4GCFIp8AVfQMCiS2ZDNxVE764fmsJNZ
	 2m1JtAQ0In9jhJ9YhGtW3YzY0wwLBPmdQy2oaFYl6e+pW1Ntl8TcrfEFI6qF2418liDn3
	 Aa+3zPAuByzXFbBtFeMYrT0ztXUS7HcKrjFPC66ZNXp4NVMDH0WYjXLuikFzjrKLdjbtI
	 q1BfEQLmAjZRfvtl+5iuT5WUgjYCd+qieASSFCYGiWXp+JBYj0qPAhubnwk65ai4R7qMw
	 pYTVV8OL5mgbsojM2n+hWWjQ5shfDd1u8c58Td+nOzjJELji21Rpu7nc9IeHNbxlAgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liJLJYZ4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzOxH0Gc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F1D606A336
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 10:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F1D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liJLJYZ4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzOxH0Gc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFbD3126538
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 10:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=; b=liJLJYZ4c1+5bjXL
	xkz3EenEcSM2kz1Qfp6lEajaTXA28bUyTaCd9fxpaZdJU5C1NjsPe+x6OunhaICo
	XZKv/PhfW5kEKr7dULI/tnUPGrKo3pAYBk0qMOAAjPLQmzZRR01S7qrQtAv7Eglr
	lT7yOluLo7ThV/fLxvAfE7ri9wiYDA7Lo7h4nmk16+nHTrzmWRyYB68oU5rKYFLW
	pl5YGgjJqgJSCioCq12D74bsowgd936ykybRuzauiwOBT7Pb9amLZdtNYLWLy3om
	gYDT0ZFA2Y+QaFTKlmIDfRTWdRll8rvAm3/C3QPo6LtiQQtgFJh4PCSpGcoOzQH7
	/Mv/jg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea912b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 10:45:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8ea828e2415so1021456b3a.1
        for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 02:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590729; x=1798195529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=;
        b=dzOxH0Gc4uWsT+LVcPl2tTxGFTOwVZERt46xY498LMn0Ey8g7xW3IGWvPU6SSOrgeO
         cZSe6+wtxuwaau30YvcNzYHVicmd6jNQM9AQN6ganXfb3veYwpxUGWM+5jdjEg1EWuvO
         aAsFTFV9gyfn8Q/Hq+TH6pHHHhh7YXY6/zscYWVuS2D8JEw8pfq2Q3Y0fMvbpAV4jaS4
         PgTtgNG+NySaJc+zcY49hR9xm3Mz3m7XNfmzFKE+IGt2SObaUX+/H9ENHUC3uB2zNhqd
         dloiuwruDAGK/b48suQvBt6at3hM0g6MQBI5BdOmJQ/hWZx0kfigTB89SWpEawkBYtSZ
         zFHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590729; x=1798195529;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=;
        b=CR6+ymLxsxGcRKwRSvV9tiEtTwknPYOjxKDvNvAiNVgpAzBxT03I+eJ2wSs6UHsDaN
         rQ5bRU5+SjtwqqmRQWl6b5w+J4ZtZtXIXhDbCFklPSyZ7X8/fXsYug9qEZwuW1VFTexZ
         73m76PyiNzpPy6NBxZNUBjIlLTWx4c24FAGNbUNsaTW2zUZDJkXjs96Mg0/xxoMcOBL5
         qe2Bu4BWAHgY3D99UOgth+l23U4LEMLeksvu/9691ZFkmR9MsBnsOhH3qFqYMk5r05nC
         X8eYOYHShebwy6W+7L0jFwfVoCkV5V4Ae1CRlV58XVfJZBiDekdTilcRt+mszANi1rlz
         JBpw==
X-Forwarded-Encrypted: i=1; AL+hErFMrnOzDa5npZiLrIzqtjocyLOaYj96ka1XJRB82Flv3/QkcNPGIU6XW6hUysnw+qXeMgk7UnF96vxX1h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKqTULZkb2afIa1r+/TEMChCSxAVqapLEzDpwqi84cjLC8Hcfo
	M0Z0E42zNXQm0/OPqcNAPlcHO+DT++Mfk01z5hf9ldMaBAhG/wOffX3pafVCnocYezGtRxk+Jkr
	nWRvNHvOdFjb8ccy9AevMqLgoGKQfH63F/KBP1SJSFx4Mh/cIqyQ9VFiExxtV79But0k=
X-Gm-Gg: AZFdTZcDKzXHoTHHZ+mhN0aqduTvgT6CFjRPtgAoK+HlAcBVddrihv18eSF1ZPb/1TT
	88KJEvfQkPmzmb3QuHSiqWWyaz0arweWeMDR6gU1YGCPxlSBTnakf/JDDOXa5ENNwdgrztFG5gO
	Qbk+BNNdGUn+BH76BP7WDfljasBrEPTXwD0korPiVefGlOWlpz5WWgYWRm/jE9k1iqc5OWYIhBP
	8+a6vz/xheDoRXrec4/2mUYfu/GBmKLFLP+1KJ0f4/Nzyzrc5Mdi1Ln6sywHBAuHuD2AuvDfjzv
	Or/qBOKGU4z4wFhYj0N3+KffeLNm1Vdn0C3hJm6KJSBbbXBKJtq/WyDPV7xot0KXyOLuK0EPS7x
	BobLum+5CfvOjQt3KddrtnS8xFjPsylWJ9FbJc4Fcj4lqbA9qSbbFrQ4Y+g7UWp2y4P5mErAJX1
	nrwEgWOXLJxY8=
X-Received: by 2002:a17:90b:35c2:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b96fe84cebmr3854953a91.8.1797590729051;
        Fri, 18 Dec 2026 02:45:29 -0800 (PST)
X-Received: by 2002:a17:90b:35c2:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b96fe84cebmr3854914a91.8.1797590728291;
        Fri, 18 Dec 2026 02:45:28 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm1448318a91.4.2026.12.18.02.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:45:27 -0800 (PST)
Message-ID: <ca0d485f-8fa0-403f-ba72-ae9667788238@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:15:21 +0530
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
Subject: Re: [PATCH v2 4/6] tee: optee: Register TEE devices on the platform
 bus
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
 <20261111-ice-migrate-tee-svc-v2-4-29d19f6c92ab@oss.qualcomm.com>
 <179757968833.13118.764308325163513742.b4-review@b4>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <179757968833.13118.764308325163513742.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX7li/usqDabM+
 gNJn+VVhyvpb6KSUcgVhDXbdb6ThlJXzrAA4Q9glvLN54adDE/BG0aef8Wjs4ot5ThDQ9ArFKte
 xtl/Edb+LXGGWd9uKNctZYojgUmAuLiFBPZvVigfkBQ5opX6PR8IZwY4udOqiIInoZOmmhB4gPu
 oHE1vCt/4yv3KdwZy+10rMsE5eCpz1KyoDszK/dz67Q0a5wopYumCD/VOfspUfHyufTv1Uf/F9K
 5+X//TLUHPT+JcxpNX50NG3Qc297wOPf7KAyurEVUZHHVN+FRuXz6Yl1kjY8FTYbJrkGuFeuwCo
 tjrljNhGyHG9OwaY2Vkj99RztsQCAraZbTcaGRKM5uIq4wcLPMubFBdZ/8mQXaEbfBKYYGyLHR8
 yj0Cs8L7Il0ILvXQTZA6PNJcwyWKrgAteNw6/i8FiPypp5aeG//hQPLS8rLCgyXqt+EC0iHd44f
 bPNQqjVGekKjMJF6v2Q==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250eca cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=I-NXzGQ5lGgM9EOJLe0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: FLIfrOVqTH7DtpvwjiBuPztAkeStxg4V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX8WsWXfRLHyOj
 FcMLod9aJxL7LV3e4hA14z5oiDMG+xVafYXVE1O/G6mLpNdVYSJgEgHbS6a1E9VY7jaufy3shtK
 V9jJ5/gRpAvy1Mqe1+dSUOUztDiNX5E=
X-Proofpoint-GUID: FLIfrOVqTH7DtpvwjiBuPztAkeStxg4V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

Hi Sumit,

On 18-12-2026 01:11 pm, Sumit Garg wrote:
>> The Qualcomm Inline Crypto Engine (ICE) driver is an independent platform
>> driver which polls on availability of a TEE interface (SCM driver) before
>> checking if the ICE secure service is supported by QTEE by querying the
>> qcom_scm_ice_available() API.
>>
>> The TEE subsystem currently does not provide any way to notify regarding
>> the availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have
>> probed. And so when migrating to the TEE subsystem via an ICE TEE client
>> driver, ICE needs to defer probe until the OPTEE ICE Pseudo TA becomes
>> available on the TEE bus. This means that for OPTEE builds without the
>> ICE PTA, the ICE driver would indefintely defer probe and the dependent
>> UFS/SDHC storage driver will fail to come online.
>>
>> Add support for optionally registering the back-end TEE devices which
>> represent a particular TEE (say OPTEE) on the platform bus via the
>> tee_platform_device_register() API. This allows drivers which poll on
>> TEE secure interface availability to be notified even if the TEE service
>> itself is not supported.
>>
>> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1d0896c4bc8f..b3458213848f 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -23017,6 +23017,7 @@ L:	linux-arm-msm@vger.kernel.org
>>  L:	linux-crypto@vger.kernel.org
>>  S:	Maintained
>>  F:	drivers/firmware/qcom/qcom_ice_tee.c
>> +F:	include/linux/firmware/qcom/qcom_ice_tee.h
>>  
>>  QUALCOMM INTERCONNECT BWMON DRIVER
>>  M:	Krzysztof Kozlowski <krzk@kernel.org>
>> diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom/qcom_ice_tee.c
>> index 694aa05847f0..39f7094439d9 100644
>> --- a/drivers/firmware/qcom/qcom_ice_tee.c
>> +++ b/drivers/firmware/qcom/qcom_ice_tee.c
>> @@ -5,6 +5,7 @@
>>  
>>  #include <linux/kernel.h>
>>  #include <linux/module.h>
>> +#include <linux/platform_device.h>
>>  #include <linux/slab.h>
>>  #include <linux/tee_drv.h>
>>  #include <linux/uuid.h>
>> @@ -22,6 +23,9 @@
>>  
>>  #define TEE_NUM_PARAMS				4
>>  
>> +/* This represents the back-end OPTEE device */
>> +static struct device *__teedev;
>> +
>>  struct qcom_ice_tee_private {
>>  	struct device *dev;
>>  	struct tee_context *ctx;
>> @@ -281,6 +285,18 @@ static int qcom_ice_tee_import_key(struct device *dev,
>>  					     lt_key, lt_key_size);
>>  }
>>  
>> +bool qcom_ice_tee_is_available(void)
>> +{
>> +	/*
>> +	 * Paired with smp_load_acquire() in qcom_ice_plat_probe().
>> +	 *
>> +	 * This marks the availability of the OPTEE interface informing the
>> +	 * polling ICE driver that the platform supports a TEE.
>> +	 */
>> +	return !!smp_load_acquire(&__teedev);
>> +}
>> +EXPORT_SYMBOL_GPL(qcom_ice_tee_is_available);
>> +
>>  static bool qcom_ice_tee_has_wrapped_key_support(struct device *dev)
>>  {
>>  	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
>> @@ -398,5 +414,30 @@ static struct tee_client_driver qcom_ice_tee_driver = {
>>  
>>  module_tee_client_driver(qcom_ice_tee_driver);
>>  
>> +static int qcom_ice_plat_probe(struct platform_device *pdev)
>> +{
>> +	/* Paired with smp_load_acquire() in qcom_ice_tee_is_available() */
>> +	smp_store_release(&__teedev, &pdev->dev);
>> +	return 0;
>> +}
>> +
>> +static const struct platform_device_id qcom_ice_plat_id_table[] = {
>> +	{
>> +		.name = "optee",
>> +	},
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(platform, qcom_ice_plat_id_table);
>> +
>> +static struct platform_driver qcom_ice_plat_driver = {
>> +	.probe = qcom_ice_plat_probe,
>> +	.id_table = qcom_ice_plat_id_table,
>> +	.driver = {
>> +		.name = "qcom-ice-plat",
>> +	},
>> +};
>> +
>> +module_platform_driver(qcom_ice_plat_driver);
>> +
>>  MODULE_LICENSE("GPL");
>>  MODULE_DESCRIPTION("Qualcomm ICE TEE driver");
>> diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
>> index 535c8619197b..8dc75c252f52 100644
>> --- a/drivers/soc/qcom/Kconfig
>> +++ b/drivers/soc/qcom/Kconfig
>> @@ -296,6 +296,7 @@ endif
>>  config QCOM_INLINE_CRYPTO_ENGINE
>>  	tristate
>>  	select QCOM_SCM
>> +	select QCOM_ICE_TEE
>>  
>>  config QCOM_KRYO_L2_ACCESSORS
>>  	bool
>> diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
>> index 452896b1858f..4844621b7497 100644
>> --- a/drivers/soc/qcom/ice.c
>> +++ b/drivers/soc/qcom/ice.c
>> @@ -18,6 +18,7 @@
>>  #include <linux/platform_device.h>
>>  #include <linux/xarray.h>
>>  
>> +#include <linux/firmware/qcom/qcom_ice_tee.h>
>>  #include <linux/firmware/qcom/qcom_scm.h>
>>  
>>  #include <soc/qcom/ice.h>
>> @@ -132,7 +133,13 @@ static bool qcom_ice_tz_ops_registered(void)
>>  
>>  static bool qcom_ice_tz_is_available(void)
>>  {
>> -	return qcom_scm_is_available();
>> +	/*
>> +	 * Both back-ends should be available before we check for
>> +	 * qcom_ice_tz_ops_registered(), otherwise we could pre-maturely
>> +	 * assume that TZ does not provide any ICE secure interface.
>> +	 */
>> +	return (qcom_scm_is_available() & qcom_ice_tee_is_available());
>> +
>>  }
>>  
>>  static int qcom_ice_tz_invalidate_key(u32 index)
>> diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
>> index 702da7d98fbc..2c0065f3d9e4 100644
>> --- a/drivers/tee/optee/ffa_abi.c
>> +++ b/drivers/tee/optee/ffa_abi.c
>> @@ -1177,6 +1177,14 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
>>  	if (rc)
>>  		goto err_unregister_devices;
>>  
>> +	/*
>> +	 * Device should only be visible on the platform bus once the
>> +	 * child devices have already been enumerated on the TEE bus.
>> +	 */
>> +	rc = tee_platform_device_register(optee->teedev, "optee");
>> +	if (rc)
>> +		goto err_unregister_devices;
>> +
>>  	INIT_WORK(&optee->rpmb_scan_bus_work, optee_bus_scan_rpmb);
>>  	optee->rpmb_intf.notifier_call = optee_rpmb_intf_rdev;
>>  	blocking_notifier_chain_register(&optee_rpmb_intf_added,
>> diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
>> index 51624443359b..85ee76173982 100644
>> --- a/drivers/tee/optee/smc_abi.c
>> +++ b/drivers/tee/optee/smc_abi.c
>> @@ -1920,6 +1920,14 @@ static int optee_probe(struct platform_device *pdev)
>>  	if (rc)
>>  		goto err_disable_shm_cache;
>>  
>> +	/*
>> +	 * Device should only be visible on the platform bus once the
>> +	 * child devices have already been enumerated on the TEE bus.
>> +	 */
>> +	rc = tee_platform_device_register(optee->teedev, "optee");
>> +	if (rc)
>> +		goto err_disable_shm_cache;
>> +
>>  	INIT_WORK(&optee->rpmb_scan_bus_work, optee_bus_scan_rpmb);
>>  	optee->rpmb_intf.notifier_call = optee_rpmb_intf_rdev;
>>  	blocking_notifier_chain_register(&optee_rpmb_intf_added,
>> diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
>> index 1aac50c7c1de..0d3c266b29c7 100644
>> --- a/drivers/tee/tee_core.c
>> +++ b/drivers/tee/tee_core.c
>> @@ -10,6 +10,7 @@
>>  #include <linux/fs.h>
>>  #include <linux/idr.h>
>>  #include <linux/module.h>
>> +#include <linux/platform_device.h>
>>  #include <linux/overflow.h>
>>  #include <linux/slab.h>
>>  #include <linux/tee_core.h>
>> @@ -1225,6 +1226,26 @@ int tee_device_register(struct tee_device *teedev)
>>  }
>>  EXPORT_SYMBOL_GPL(tee_device_register);
>>  
>> +static void plat_tee_free(void *data)
>> +{
>> +	struct platform_device *plat_dev = data;
>> +
>> +	platform_device_unregister(plat_dev);
>> +}
>> +
>> +int tee_platform_device_register(struct tee_device *teedev, const char *teename)
> 
> I agree with Eric here, registering a platform device from the TEE core just
> to signal that a TEE driver has probed isn't the right abstraction. Also,
> the OP-TEE SMC ABI platform driver is called "optee" too, so
> platform_match() will match it against this device by name.
> 
> And this approach isn't FF-A ABI compatible at all.
> 
> The alternative you proposed with a reserved UUID device on the TEE bus is
> also a hack, devices on the TEE bus are meant to represent services that
> clients can open sessions with.
> 
> OP-TEE enumerates the PTA based devices synchronously from optee_probe(),
> so once the OP-TEE device is bound, an ICE device missing on the TEE bus
> means the ICE PTA isn't there.
> 
> I think you should rather expose an API from TEE core to check when the
> TEE implementation device (in current case being OP-TEE) is available or
> otherwise defer probe until it is.

Ack. Thanks for this suggestion Sumit. I will try to add an API which checks
for TEE devices registered with the TEE subsystem.

> 
> Also, the TEE core, OP-TEE and ICE driver changes should be separate
> patches.
>

Ack, will ensure I keep these commits separate.

Regards,
Harshal
 
> -Sumit
> 

