Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338088;
	b=txIcRynOtk5XI99S28az/vRyuj8JWUyo8yY6E2+Wf60kkhwqDKpwF26GdpL3qhdVDqUf
	 iPBafYIFMmssfBxHik9jzoxaQIITbcZWjx6+Zc3+6l/gWyyy1bKJUApU1+RWxlZ6YdcNC
	 N4QUQIQdwMmyjgRtlNyOlvfEiOFvAe/FeOgMVu6nT8CkcihD4HScdgxeSfF9c1BR6U/PY
	 xEPx3OH+eWxyXHf/JppnjGJb1jKmKbugXy7XpHeU6K0vyUvpaTa86Sx8qGCgmjdbfeyMN
	 pIiYWDQt2HHCSv11hkSr1l1wWQpGBCDXkxvdft0Pm4JTUemYQ/VDmN79AHdA3K/DEFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
	b=xKDMC3yht3GCc6njPP/oNaEOAsGOSYVN8XctMUefqD2fSkJ9uGlV6Cu4tlFe3BbGr9Fw
	 w/LWu01OwybPhiZdHG6sCYrT2vXl9AzAvnFqRF0mZEDt9DsZ/K5pVjChMj0LTIZjwAoSz
	 vclkrqzY/10RpsWOLWFOztDt+xLrhXD1Mm9/zNlluOSwY5WhwFXlq/ufp3jf0KInjn2tD
	 g0Sssfmu6Pr5r6EtP29EfdHwXJCEl5g4QvDTxouwgqpiE8Nzub1f3EaS0DkC8+lxLyl3G
	 +9X9hvIPu55uAaEWXBv49Hd3TSvWtDH/GW+6f6F3+DcvxWPP0cT/M7Sm99u50aAXy/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE620606A321
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE620606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXWt0IjF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPd8W144823
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhx7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:34:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e6eed6e76so17801181cf.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 04:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=aXWt0IjF+1CTOcsLnqAxcfW1smrcwC3/cP5y/CKHiBg99r4I4jFYMkAo6fxVVemooO
         sni1sCs8bor7M8g21kC2j8dTnbApxwplsWttEYZpSWVSw0ZyQonW1GuYipOyCrpT2p4G
         xlpeAlg4/xXcX9d6Ud7q7xA5UpdbNGtqf36WJOCrUSDW6+6a0aCu9aP0trzVW4G/aLwY
         JVtQh/CZxQj8s5jliBO/eDhFoOYTie3uFVUCPCZ3nfjqJkimY6Cxg2vDZ639SAdhnZZz
         XIQuNoY1kKUSv9YmRW01YJvVblg1CJtr7V1zSPMhiD7xgcq7EnaVAbJqxPeNpjBbwX55
         dStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=ypzmu0JPS1XAsyGDwaHsHS23SGcfLWY3v8XpSHiDrnW6YDarRebSC3vbmYBaWT1slg
         mAt28mmOfcHaw8JCsFmHTK6fc4Szca/jFgTaGq6+w3YaITzRvwHPh29kjlkRRJYFakkl
         rGkxFHmjpfZUsJApzA35g1PHQORjhS8QM+ZzgmXLmC5EFQIyITTvRq9Bn4UFWhWPctmP
         IoRymxTaLjPiNYeIpnUO0XXlCZtCI+uGV+5pgIOU6K9tvmHZKJ3gXr8Aw2xPDd0apq8c
         KUonqJLeUYaJ8bjOq3jzToE39T9B0TclGELSIuqyx/PvI2JPSfEmMn3FbmhlSDzkRjuQ
         tB9w==
X-Forwarded-Encrypted: i=1; AL+hErFJIae0c1XGKlotPvymO1bVfv+M5emu31fBgRA8u/Ry24yPu+vCsj6YUWRQCTLbY5uDg43ngV2RxISnVs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVLM+OGlDl43kOx+x/I6pFDujCecdpQmBF+SERZlDAvXplNXVW
	xKkiyuA/aRE2IPoXHxwlOeDm0p1wQ/8VjfeiFWbGJoXqrxjCmqgLNNvYs/Ujpgwgrxqe877x2JA
	HBDrnzZFdnWBRPv15V8Y+2oZonSclciTjuTtKorZ80uDLVLqCXCS0oV52e2Ody+rLtag=
X-Gm-Gg: AZFdTZfjPhRRuT1MY58FYEqoh38Zmi5yCxw6cBx4IomAzHe+kKTZZt31FcfPps8WbhY
	bv9WLHNULF7csfxiMqe0vj0mk7iObKRxtoqATTy4fLvdnD4b42lEqoEwM9UfXKAdtbNYVz4hStM
	dudll77HVN+5hr/i6gWKQ7PZNfk9Y0+wAYV+ing2diNPU44+A0wjp+74HogurEewzmmAcURbb1T
	1GeB4AYeRSueVGP71CV/bxfvwR8O0STNWEhGqLvx1kc37F68qEjkrgMb6EU3wLoBN1bDMuy6Xda
	Y6i7Bta0/6vJ0KYA+hIr40FdkuW9/9Qgo7vBOyouHUscyQ2xUTVRXoP/g6jWRpaqrhozMFHPbwp
	p0GRpHD31ckMsYozenVNqnRpSc1V4ol7iEz+0+CxFYWH5eqgXNYMKQcUbEsQ7RX1zk0yb8dUe7A
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627301cf.54.1797338086037;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: BF58ShzoZG5COoWLO0ezJHqnscuvoJn7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4NFbdW7Vqzch
 W9kgbE8xOnDGH2UvSJyvgCbhjYSp4nTEPhbYX+x4TBbqKOgpfz3bi1MtduefkWi8AUo73WSTO/p
 aiZQiHJ2/dzT//8aleUhZbE3wJ5GwA2RdGoHUlk9vFL3Wv12f5EIQ2d80yG0AmLBcJI83ubKrSf
 kh2cPdne4c+j30xRCFpUKp1anSExYKTaN9uBDo7ORdiso/4ZJ0mpLaRjZWZm/n/MoYFeDuEEOag
 uqDUBPJujj0eWvJnZNYmBrY4OB2m4Lj5MQUdIa7EN7rIFvfdOjjZaEXNpvmw4d015m1wSqXk0XS
 wF1Rhnprykn/CfDhhaVQTj9EDkLnMCOYie5ixkwEHC75ZeOguBiXqW+PFhTvhj5dheZaVA2MPyU
 /Tq/yJuzdraeGp0F4iX8BfzVEpPDgc6wf12H0ZEDXh2uCXzAb9ZDQr1mBgwMEHswpZIXWAWlFW7
 FlICTQ6a9k1q63nHY+Q==
X-Proofpoint-ORIG-GUID: BF58ShzoZG5COoWLO0ezJHqnscuvoJn7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX751+KACOzXJp
 MTKiZeh482QMepemFTVKVerGn2za3im2J1sMEFZE188hl+9tloASfXgL7ai/3cVUq8Yt5ZpXoSM
 VGeTOgPgoowCI2wQ6nXKwtpP8qep5fI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2133e6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
