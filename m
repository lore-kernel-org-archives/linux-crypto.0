Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107846;
	b=gRekKjchg2JuH7iPr3pthT2BlpvDB7YE9zLIb6NIxpu8k0D3wmc9RPmam7/ZDY7/2H5W
	 QihmDdezP+wmVKhpG8GOhdL97jWKN/WAVBCG2nlS7O7pVPepW33UWbp7Ub8PKLoZEN5TJ
	 ecXM8FaWgz7trd0OPGmq/lc8OAa+MvNnwkd4PdOotw91m2oRsxIdRRTg7NkuR5Q0HawmV
	 yxW4Ci559JTeI2m8jlj7UQTppCjUTIjP2A6dJBSsOzylQaQrR7QCUMQUtITxuyLcEurzq
	 vJNb3OBXB0FOY9g7/djGTwDrrvLOJEHqTLGXr5f4/JLGCocpcD3k3Q+RENp1+uZ7VLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
	b=wQJd4eguBJjf5QSKtH4m7SaLjCpDb4sNpEOaLX0gitJSd7p6OFFPPXAYE3Os43GjzRu/
	 UkpOm1xPSZxNPbxB93mqLzROpUoOi8rJS6ru3tJbRwaGk2Cpx94mJimz+uEVfjFAmu0C9
	 Tp2UnHaHKoVGR7QN3t7abwMi2jw6Ow7kyfPj8LWIFalgtVDhKWc+/2gH1K2BIfR7qdYW/
	 qUetIHqCU6tHSQYoMBt4SAP3TITdkyRFH2suSlS1Z5KqEBn0TRhqhFdZi/8eiWbxajfib
	 S7JGk3krq6nmV5zamOsWZAdiLQlxtlt1C1jsvkBsdiyk8yaTNFWJINB/ElIMwgwSl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677EF606A693
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677EF606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xYkO4156645
	for <linux-crypto@vger.kernel.org>; Tue, 1 Dec 2026 06:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=; b=dYyWi3OLaIiQLSnG
	see8JdFHM4SxgJM583FwVwUYeNUizTLc0iy1YSI5pEzv3cs+23o5Hq/4NuoFfe0v
	Axk4Kt3RRF+9I7aXyphlGZtJjY0guaOHwTjn9PGeEVcBPOLe0rz83O4Ua1592/ud
	TZtcmP+pKImfSplls03CtUSMnJXFAz3qYodIj2XkGBbqL5oUk/go5Lx6HhTJwx/5
	SI6fDjAY0jNHWuGngX7r0fmLJXdQi1pNzzb0z9EUM/ckzoMcuZctZYZ+XVFMvrvU
	u7/4BDoRSvDBzvxaIJ13F9HKpWVf75aCuxS+Kx2KMXN1x5dwCVXChGWQsfua3U9D
	g1VMkw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts0kab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 06:50:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3442773a91.1
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 22:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107845; x=1796712645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=DPwWf2tSRfTFDw5ZUEPNsq3OI5sId4wWO643L0aRN/VdZ1+idHw/nqpFybTGAX61ns
         cbG5nrgJ1TkUuCs2rYKD6MLSRzcWCTdUQ8O1g2xWba2UTKahZ41uA6lmjYkots+t9BXQ
         u6RcZzT4rvqbw4Tz9PSXhBddPPJWQyQ95Nw81Nnh3cXIxE6eo88yVj7W6QgVG4rT51j+
         ZFkauyTs5lKrrWLCoXQAnNYXjQyN0cg+STdYesIm6qLlXtXt1hQXpXP8HkiJh1YP3Gxx
         O/qpOqvPoow4DnJtOdnYry0ymdUMG1fJX3CfpojF/rBESNTJ1xerNKWPjCzf1Fkdw824
         L+gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107845; x=1796712645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=1VOvuI7CUFCEBUqcmfYJaqrsve+fUUJvqs+QlTGLdqkzXh7oh+2L9Uq9kq3PwwVwi+
         6xMzws3YRxARJnwRl6oOJ5uBHsj34dKVF24jLT+SevOFhHwpGYNjzp6tnsi6CRfHHKEK
         b55z6Q12GkpE/eQNIwyZcgkUhs6hwdgpZGHUcxy028m3KegrlnL6PaihRpLM5MGct17T
         g8OlRjiE6CYbpnHGcin8h0sdt9Aq7BI5ilGXoq4s/2ZUkIB5QZ/m1D09UeaeUVgZ3O03
         3Ool33+pNPnTEVdo1nAiNOyA4ZcVP8wX3LOXbjTMD0e0BHmepBZ4r5DYDhgnG3Epgaql
         qo+w==
X-Forwarded-Encrypted: i=1; AL+hErFkfpIlleGooiB0eWUaDJVS/DKV3uBukQEqkmduzHvMBOZC6Q8B03vJNsEOlPl+SdA9br29AgJZbWnPsxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x+Yll31CLdDtQC5ETuaYwT+6qdr8HFl8X92PzGeWwHbeTYwkB
	n79RAV2zC97GvFR94/qshxWuvkzKX+4HYDnKH3VW2Gl2wYVSAZb+JuQL6wOtRSHL95xAj6VZOz3
	vBT52ByqMrNJJGmwakDWhmkCFccTXSNLFUGQWsOBhOFYys/VZnSD7WGbBkYsxbG6bkbs=
X-Gm-Gg: AZFdTZc69moCmd3yXt9181EO2hdwN/S5s3w7eFrMQRXfLc2O7Tl1ADh5yt+PuhUr7VH
	3kCbmN+GyivBUbvvSGzTOVuF0auLxA/GPA/+3iSrJmyVS15mhbk+FeySaB1CLhlUn18NdcGdX7W
	DAWSWQ0lcTdTGuuKBuHBYq5odKG9TRTe+JdMcOBAGGGWowKl/GsDEWyNJm6xO9mjKhp3EtNVHiI
	B8ZNOKlccNkchxndzGSabrC9Z6D0KdXkRBxVLeruI53Tkuxj7WvmrojfnUkrjFbXAi0Ck4oTrEo
	EVGrgTP8IGyo0deM4g7q2ttAX1M6m7J31H6Zkt1WCLekm+t3m5lTr2NAun8XvQouABSHeHWMliI
	GCPkGuYT5exXkVGPkZLrmL5dZklH5aKI0mwZ47/pfR4NBnzvDdFwDlyY55JyL4xJ/IbGQ5R3ckU
	6MGok=
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021676a91.37.1796107844731;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021652a91.37.1796107844239;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm13700920a91.2.2026.11.30.22.50.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:50:43 -0800 (PST)
Message-ID: <51a4304d-2280-4fa3-a811-91ec46001148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:20:35 +0530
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
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0x1hUJDNR036
 aC3Wil+F9bLYqlrDWen9inCZVnhDSpSaXiYit3VPgkEv7HBOvnYSKCg71UikVWWyqS01VYeGiSE
 Ln2qE/Qf9HKuoD04mTjaYy0g+M5rYicChQEjpJmuMnqEAY3lDNfwk71Yq+LGfdyZs3Vc7bhGgnY
 MUUIlTlBcb9xtpf301E/LEeVkywk+70TqGFUet/H8Xf5/Tcl19BX1ikhrEmTX2UlrTAlZFduyqN
 iwjvzPBlSB1leO/mgtMzuABVM97rtWH5e6rSMlwLDHemsfmVyfvzIEqA9CA4ab22RwRyr/ru97R
 af5y7jiNnL0CgmAr7lIBsfJp7mmH2/jYS6hxG0YBck2PiUthfEnUziNkjNRFDEyC/DTIXP1rBIu
 2M1KER+BET5Ybw2wUtJ8A+mqDY6tEL1VpY2rvTr9C4NqZN7zNcVNMjhdyhgVbVuYEnD75GNzYSa
 YDx1fPdXjVSX/9MGETQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+w0lkzxxQ8UM
 bUI+jlifiQwGSbHoSXH8EIeOHlVOq8bsY5aTNcSZpSGVa2TAdiKGfuo/7enq3F7FkYpfaQ5xcfv
 iqayArz87Waxz2ujF/KI0uV+R9S9u3A=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e6e45 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q2NR5oYpVGZ9Ku3_tyoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: r5RZa9oRLo9udlc8bPBLeVP__V7ZLOHV
X-Proofpoint-GUID: r5RZa9oRLo9udlc8bPBLeVP__V7ZLOHV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026

On 30-11-2026 18:57, Ulf Hansson wrote:
> On Thu, Nov 12, 2026 at 11:39 PM Abhinaba Rakshit
> <abhinaba.rakshit@oss.qualcomm.com> wrote:
>>
>> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Engine)
>> using the OPP framework. During ICE device probe, the driver now attempts to
>> parse an optional OPP table from the ICE-specific device tree node for
>> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
>> and is invoked by UFS host controller driver in response to clock scaling
>> requests, ensuring coordination between ICE and host controller.
> 
> Okay, so I had a closer look at this and I think a better way forward
> is to start by adding support for runtime PM for ICE. Then we can add
> OPP support for ICE on top.
> 
> To implement runtime PM support for ICE, I suggest during the probe of
> the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
> hook up a device link from the consumer (sdhci-msm) to the supplier
> (ice). In this way, there is no need for the explicit calls to
> qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
> will be handled through the runtime PM core.

I am working on enabling runtime PM in ice[1] and we can review/discuss
the implementation there. Btw, without opp table too the ice clocks are
left default on after ice probe.

I think adding link should avoid making explicit qcom_ice_resume/suspend
calls from sdhci-msm/ufs-qcom driver which seems valuable suggestion but
there's an issue identified where program_key calls arrive before
qcom_ice_enable happens in ufs-qcom/sdhci-msm. Let me check if using
devlink help in fixing that too. I am going to post v3 for storage
drivers fixes and will incorporate this suggestion too.

[1]
https://lore.kernel.org/all/20261022-qcom_ice_pm_enable-v1-3-f7a84086c651@oss.qualcomm.com/

-- 
Regards
Kuldeep

