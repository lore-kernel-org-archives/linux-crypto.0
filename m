Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212822;
	b=Jtg7vcxOscAy0xLcc5nii+zE9CpMLu3M0zqEDyhXau0Bkg0GqDNCdHPz10zLUWrcV7hB
	 MfZLULxyf6bY6rZNh7z99foeACRNLg4da3mA9HrhlGthLUhlVr85Tmii5RNBkepA/QM+s
	 F/FpiYql2cOKcdpEvuFAN/meqCC0eRuYR1Cmh8w1MWx0Jg+Ws1s+cGKv1owcgjc2zwOvJ
	 PuLRuRsOKtbsoXPbYgYVZn0QD3MrhHUhB8KRM4QpGxTDSRuO3H3xSyZpnOAT7+gKVv0nT
	 VL4i4bUyn29VifjzAsJBHTXn/Uk+BLHJv8bHH9LQid+RgmVJb3XTebhR9hzBYqp6hDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=;
	b=R6cJTXgFv1nT157YUCGH38eZQU9FFGWczSYhoIl3U3VFBfFrc2gl3Bk/CiNKdYoJL88i
	 U7xrmahC59CV7PAFQdnh/4tTyzHRIfNso/Z3P7eKq2NIB8tRQUSNszSWgxvyTWvF0t+lq
	 i54F5AlIaQCVdeqGozInpVAEQF/PGqJjqK9Nh1geUf12gvU1dqJdbbrAhnouH7dvXYP5d
	 0pbFusks7/yN65/Z47+R46CeDNO9eHXNx4G0kikUNCuWf/Yxotck4nJe5Z8q1N3yu2vcD
	 GsTnIors8i7hB1BnLdm+boyRpbERC1fwa5/e85o1jbP9Sm/svpZXAGst3WAMQaWR/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjqvjaf5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFoyfWVm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD20E606A322
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 12:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD20E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjqvjaf5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFoyfWVm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BfQFP2382937
	for <linux-crypto@vger.kernel.org>; Wed, 2 Dec 2026 12:00:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=; b=jjqvjaf5oJqmoljC
	sJBKVhK2ZL8Al6jRXY+J0XmIy1yfV2PM9S1SyIrT1XO2gTQte5b/XUM0ploPZm2Q
	0UNAh4XAWtDQ8au3TV4HDGNHkG43yjW46V2o69GWfWwW4c/wExP7IYFPUUycpqYy
	DRdurlpsXVMmuVIHdVK4Rp3vj0Dp4i4mNm4n08TqLdyqR3Hy0SE6eCGiJqhV1AES
	0Ox0dG48JWH9tasLuso29ZqgBfQaFbyEWkFGAMyHEd8MvYJV1zjaeNuHq3jz77/V
	13BS19anLYqnjJzgOmSEg6Ue5OqOmY18JiawX5iVTI916IlTMFEi0yoPc0Gme/Fo
	+Mc3Rw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k7ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 12:00:21 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso3620096b3a.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 04:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212820; x=1796817620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=;
        b=YFoyfWVmzBFkd1nZcPwqDdA0pISTYhlGLIw440Rf+DVNov7ZE9HeSs7zkSC6wowZ1I
         lRCNwgL7ew23oYLM7mpNwZNkIENmvFn+EYqO9GE1lZsg5gplSKfj3suL2aVDuidYqQgO
         drwYk1L0V4W03nXnTWS1q9WkmsqxPJAA/qU9tMQUayiqtUeu82PRt8p7TtGwp2fFgw1p
         JcjGw9SxKHV0TxppbzX3qVn3sbTaa2KpQaw49HBGQ271t/7i+y1+QRhIJjS8I/2PDggq
         EjrLzo5yTKZLYnYksvJdBbVZoNKyqdp/Xrbqohv3xWyLD+xTKq6jLuRxeaNGmITb+jAe
         ofDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212820; x=1796817620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=;
        b=nKKiHkVEVoQ3pwcsJtcJdj8BZ4FlL+6oZYO5nikzxRlrxAg22rJs5DAZnCI+HCFvuE
         kSQS5vujGAbKhq02xecmZh9tzrBtgJYdIkkWy1zXNmBHK/4ya94iOhowNOhtmn9ExKOy
         x/C8RRbsu/neRMXR1PNUwYr43LC6c4AwDw12BvoVflJaTbk/fBLblZYQiO3o/CYrMkX5
         oDu1rzc283ObuyaHwCD6PBxLfc0QO+RZPOnP6PQw4fQ9v5K/ugCTThY7A5q7t1p0rctP
         tIw7qpaZH7YlAqQaAVVG3a1y3/V+0JGRpPwY8zgYS8I0UUWv4sfcRSKc3YUDkt6yWobq
         +Xxg==
X-Forwarded-Encrypted: i=1; AL+hErEkyCnxvt+jS+7TtjLQOkroKXWM/2Exav5+VWGTovsuU3dEgVnYfx+kNgNYftf6GgXN1Kznjcc3Y6ySDJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XvkmdlNeEbRxOLGxnYFg5tQQw/96somd0rF12Kj8eO7fObfKG
	mYV6OkxKrjwkk8OChnxNp5RsAVv6YkPzsYUABTLiUHs+/XX5FeWwSB02TRR6XzUTBDBYhfyfeZS
	W34SPNl8LaEoSxbIBp7PZ1atUOoeHkW1JvE1uSQztzLLOedZQshmynFh/ZgNj9Equ+jQ=
X-Gm-Gg: AZFdTZeuhHyXI0u6n4+9/yISRGk1EhZ6DS6uP1LkUvSHqp0eWlElJnzKYScLmUUAgN7
	cvslpZcmW4Qc6EQgxPTITT3TrGqXYWqBQjX6syB2J2/CI0nMPEv9i2kwrm6TIthzGsL5K8f5KUz
	llW31vh44RnA7Pg7I4ORudXXwvt3GKwK0RCYt3f0X23c3Y0BN8YJIg+204PaHaZD1WUCyiInZNa
	sVJmm0IorFC6hsI8+F5fktMsIxKlvECv2dK32iqr8lCFmPTXWToWkMa7Nz376H7HE0EsaDRZwx0
	EM7xhnoQuH/QRfLAVeZnbeC5uT3Gh/+BjuI2hv6mKaNxh0PzPWExc5kzv/fDCUd39QFUt/oEQKs
	zrsLDO/VqUH9jN7WZ1PwBwuwc3PK8qjrAxYUxdoSjvdvNlfcFQfoaGf1mxyy/PvBnR5sp65ZX0j
	r7yw==
X-Received: by 2002:a05:6a00:3017:b0:8bf:d8f5:3c0d with SMTP id d2e1a72fcca58-8c87cb46943mr33766488b3a.35.1796212820055;
        Wed, 02 Dec 2026 04:00:20 -0800 (PST)
X-Received: by 2002:a05:6a00:3017:b0:8bf:d8f5:3c0d with SMTP id d2e1a72fcca58-8c87cb46943mr33766437b3a.35.1796212819502;
        Wed, 02 Dec 2026 04:00:19 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1d71dsm22074591b3a.53.2026.12.02.04.00.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:00:19 -0800 (PST)
Message-ID: <712ebeca-73ca-405a-bc76-7719fdb43c02@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:30:11 +0530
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
Subject: Re: [PATCH v13 3/6] mmc: sdhci-msm: Set ICE clk to TURBO at sdhci ICE
 init
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <20261113-enable-ice-clock-scaling-v13-3-258dc817bd63@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-3-258dc817bd63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b100855 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=c40gR4PS_CFvn4TQflgA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX1qAuFk74p/VH
 5D2klYX0AA/h7ZJM9zXF8acSQdSZUd3Xm5r8tZX2eu8a4GgDd/gQaDIDTKNn6bsmye3bHrS4xHX
 SF2DpP7wsbyihN9j4zunjyTj3+XkwAo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX7CCti3Ia6vwM
 okj42zC45hFjbTyJLbKKbu7JiCR1QgEzOe9oFeFHwLlBfmgVb7kj5rn+PW+ozjuVZl0Zd2mhWvj
 tVP1VmK+sk/j2BietOCnq39RBYKfVgL47NUeJBleBlGF7KXZtytw04bZGESQaDpN3lxaFcIAkRj
 w8eGgSTsanR00bqOSnSieUQhQJhVCudewg3KjDBq351gXUl2+KxTD5dpV9htV2oArqiPbe863Kf
 BNsCTP7ReNVSGh+EJ3p4/XUC44h0qhoYjwAzlvRRUFzLJblv0m2ChCgMBY8equhWeZYTiDq8fPy
 /4MM5b4TAWWWRQq6LSGhHz5mxjJiR2AWTQkmBH6KZ1VnmCTP657wQCqo09XmZIF/SHtvpop8F5L
 xiVbzjoV9UPCgJLwp2PI/UZKlUdcg3N/uCCDktqbKC0lxKmm1OAgQjsADCohjLffyhOdhV712Z/
 +98UjobT6/h270U03Pw==
X-Proofpoint-ORIG-GUID: bP5n-Jhjvt4t1F9t1ZUteM2TTeEaa-If
X-Proofpoint-GUID: bP5n-Jhjvt4t1F9t1ZUteM2TTeEaa-If
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020047

On 13-11-2026 04:08, Abhinaba Rakshit wrote:
> MMC controller lacks a clock scaling mechanism, unlike the UFS
> controller. By default, the MMC controller is set to TURBO mode
> during probe, but the ICE clock remains at XO frequency,
> leading to read/write performance degradation on eMMC.
> 
> To address this, set the ICE clock to TURBO during sdhci_msm_ice_init
> to align it with the controller clock. This ensures consistent
> performance and avoids mismatches between the controller
> and ICE clock frequencies.
> 
> For platforms where ICE is represented as a separate device,
> use the OPP framework to vote for TURBO mode, maintaining
> proper voltage and power domain constraints.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
> ---
>  drivers/mmc/host/sdhci-msm.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba47d6b75578f01d8de6ee9beea3b1e080..652c5cfc87bcc3c59b845b9e2fd785bcba197fa0 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -1902,6 +1902,16 @@ static void sdhci_msm_set_clock(struct sdhci_host *host, unsigned int clock)
>  
>  static const struct blk_crypto_ll_ops sdhci_msm_crypto_ops; /* forward decl */
>  
> +static int sdhci_msm_ice_scale_clk(struct sdhci_msm_host *msm_host,
> +				   unsigned long target_freq,
> +				   bool round_ceil)
> +{
> +	if (msm_host->mmc->caps2 & MMC_CAP2_CRYPTO)

Calling this function after setting MMC_CAP2_CRYPTO and again check here?

> +		return qcom_ice_scale_clk(msm_host->ice, target_freq, round_ceil);
> +
> +	return 0;
> +}
> +
>  static int sdhci_msm_ice_init(struct sdhci_msm_host *msm_host,
>  			      struct cqhci_host *cq_host)
>  {
> @@ -1960,6 +1970,11 @@ static int sdhci_msm_ice_init(struct sdhci_msm_host *msm_host,
>  
>  	mmc->caps2 |= MMC_CAP2_CRYPTO;
>  	mmc->caps2 |= MMC_CAP2_CRYPTO_NO_REPROG;
> +
> +	err = sdhci_msm_ice_scale_clk(msm_host, ULONG_MAX, false);
> +	if (err && err != -EOPNOTSUPP)
> +		dev_warn(dev, "Unable to boost ICE clock to TURBO\n");
> +
>  	return 0;
>  }
>  
> @@ -2160,6 +2175,13 @@ sdhci_msm_ice_suspend(struct sdhci_msm_host *msm_host)
>  static inline void sdhci_msm_ice_restore(struct sdhci_host *host)
>  {
>  }
> +
> +static inline int
> +sdhci_msm_ice_scale_clk(struct sdhci_msm_host *msm_host, unsigned long target_freq,
> +			bool round_ceil)
> +{
> +	return 0;
> +}

The stub is not needed.
I think you can simplify sdhci_msm_ice_scale_clk directly to it clk
scaling API.

Also, did you check on talos where legacy binding is present?
As talos doesn't have standalone DT node and is bind to sdhc node.
Means scaling also will eventually keep at same rate only.

-- 
Regards
Kuldeep

