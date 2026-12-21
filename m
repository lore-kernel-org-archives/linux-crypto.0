Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843372;
	b=Z+6aG48gmNKLWukrDLnvbBXQVlNq19qsFvVqZAZ1CLqAsYYqA/6JAsqa/ndG/N2MBs9T
	 LGPHtL2VUsK2jAPbvDTiTSEFtKQrCJ97ala8vSPgycUWw1wShbe8LFecSYJArIMFxGdHg
	 A04Wy81Rcymg+E48Jp3MfM/2KByzYmq0ZyLbdEgoaZJmCXyZjDIIbv5l0PhJt5D2wjirt
	 eMOsOSu74YyKaee7vaoLFvPTBYmdBaiYI2XxX2jBgcqHzezxJlGfOK3ChCZhkC39N9k3I
	 Igm9i/2tNH4JLP2FJ7yTf6paCbBD63sHUJT0L/bQh7cOb0VZa94HAUku2bJM2RnC7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
	b=E8Ghk34jDgyXRYYwK7QK/Vagrtt6V5niZLPKlqvF0OBGL5Bx0paEAK0obIqc48VoCizP
	 WjlPb0E1jRhu0d03jMceBofoXEKbSrASTVGSvXFdRSwp2WvfUxUKw+3UtDK7M7Ih8h2ox
	 MvfJTakdBFK1i9CKg/KSNCyJMnDBDW0NhLqJ+B0bAIrzn5aRDxv2pi/LNnVQ3tv009TcJ
	 ZOqYw4vLPrMAVTg5s8WTQhHOeVC3pXmzuZvtY6zBmO7SY78UBg8WZEyu7R3voWUf7HZ6f
	 y4zGx4joznCK3sHGxzLwaMvv5vodco4wrD4wPcpf3Wom3ditDnVbfIcYriUPbZw/FGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8fwEpZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb2E0BLM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D95606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8fwEpZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb2E0BLM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pgcD530465
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:56:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=; b=Y8fwEpZvkEnRVwS5
	0cdObNBC/Oi4oEYrAo6Z+Zrz6l+dzZZPD5Zs2zCv3tcMJpgMo4va/K6o3YSqLhTz
	5vGxvN8mJgo+/r9L0eh+fqJbejgzmwlZCHmDHLp9rqLH+F0laHTrVcgaxzyR2Yhz
	Z57yIsFlaIcnJMBvIYwzcu7w79qFfkD3tYKj7kqaoahPPF9QYct1gTgsnwLZMZbi
	RnvMEMbCYM6tUI5zASUBI20Ceo2UsyJpjan7wLe0EVr1raY+Dt1UqEy8Q0tkJthd
	cQaqtsIk6L0ZnKdDUBqZIiWRpeP/rOUVkXho1G55mzqnbrd2zI83vNod/LDfKs8m
	xcRg5g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgerh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:56:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so55459315ad.2
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843371; x=1798448171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
        b=Wb2E0BLMjNsd4THba7gMH4QOdad0XRZa/ERjuJ1hroFNnYBA/yMVNPta44/NPeI4Kt
         aA4CdKakWlP2YfqWa2gmLYW6nh7OMb+Nxa3hcPGvAlTwV3kUTCD7lTMWFgc77RLCaJNc
         Vnrlkzeh4Tu88/NarwUZ4AmrLGhdogswiDP+lDAVujT3b7gl6Cue3YKaPV7gzgACUvTE
         rYZgFy8otaz4WOxlJ01dT/b8vi4bZrS1FhwBFnws7RIpogrDNbYl70pI8ZrSelRW3PMl
         wYhK0yywDwWeTSM921arH4Og9PBd9F1epJXZn83GTAjEbdB4pLidf7VtYUvujJ+qlyRz
         2dZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843371; x=1798448171;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
        b=lkwPEjxF+PJnSYBiZ+HCBKsXc6oli5FtIRKV+US0or9SselxcTYRvWjuobcxyJhirX
         2Zp9PCPJMZCfplH+yQ1S3Jjf7eLaIRg6BPf5XDheohwguz7MYuPLdbQpZuQT5NKdUGCX
         hfOIFfHd9sovjCgPBknJG+rdHpN0jW8kyWyf88HRROFloVku6ein5EGZEr9eGL28uO8i
         uWy+06YxMTNKk6/GHt/3RUshR4dRc4ql+K/YaVD9Gh2xTkg4D6eaP/ooNm+FY+11DrRv
         nr4OEpqaIYeuY7dfmYhGmO06UXfeaz2YKVnDmaSIPU0/QVQWd313l53hwpfc3J6kmaJc
         mwIg==
X-Forwarded-Encrypted: i=1; AL+hErHzTNFONBbXXLfaAYfaQxkRwpsTl10JRDLbwC6OYXAGnInHMnq/8L85lP5nuu/9njUDvIKwDCvz0OcchWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz5rxFkl8lZxtpbWkH6BjHQQOGlEdA+QRsRfCXWrL48LSmT1CY
	OkiiAE0k7qdaO1+oBQHu2+ZNdgBISTIeSJpPVY1IW6D9CX9SQ2P+dPWiu0aCh4Ho49jKyanL2tY
	sJVsPwBrEQ4hSgyLFllYrbIsOeVF/vBIQehkW1ccMl0sgBrS5HhBAJ23T0+N0RzhzCfo=
X-Gm-Gg: AZFdTZe1nePj1bgFlCF4+9y/WU7f+uU/9mU370UwhgpoNEeCbsGOBUvNVWrHrgwck8H
	QTcQ02HMSMcPYoEDaaPfPWOArOLH2xmlIyB7zfXoRHD0SQc5OqLKpHSYjlcS0oaKLwApazsLmmo
	r2yDHn3M3U0DSn+5DaCgVt2YBHayUZ1TCxq4Zrq1YSQG0/Yh+mX3OFjT3+PN4QytEVsx6ts+fj2
	v8o0PUmk4NUvl5hqwZ8H1t62tYD6nKAQjEsN8mcmT8+GpDBXVpBhUP6WxRsVfKcY9hMLBSUfIYZ
	lcg9MV97zBKTs4AhI/QcqsSX1f/EGHB05O+gchJ8kUwMj3HWpKvHGHndW2vkjIErwoMz15W30tq
	+++jUh7edmr05OR2dN+ycRbOQh3BND2QfzSbUa66dzB0YQL+fS5tp1ROspmbuiog+K0rhpaGNHF
	PyNMFjfmWoUauzEihHYoGwk4T8x/axI6zUXd0+skEr3sw=
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr55330645ad.45.1797843370789;
        Mon, 21 Dec 2026 00:56:10 -0800 (PST)
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr55330365ad.45.1797843370304;
        Mon, 21 Dec 2026 00:56:10 -0800 (PST)
Received: from [10.133.33.203] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm18558125ad.36.2026.12.21.00.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:56:09 -0800 (PST)
Message-ID: <b791b1f9-634b-4344-a910-bc4b86b05e57@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:56:05 +0800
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
Subject: Re: [PATCH v3 4/9] crypto: qce: Configure Crypto6 before issuing data
 DMA
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
 <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
In-Reply-To: <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX5OtCQyLCPNko
 4gIZqyS7OAx3jLYf5sy/bF56Bu06WyiNhsaOFaBaPLLIMDDeN+lkM9Ff/hQAHtpyeBnrnDHRew9
 FxkUkQ3exfLPS4MqNmVDRtAmdq8dIu58EEYtiLlnrUGrmJH995ecjwep7KEzwI3/6YChJO4mAwD
 efygabnPeIn7iD8wWvl8bEZX+uNHSMuwOFPzL2ZhfzD3suuwrS1EXcj+UX9UjdN3KynocVoh3aK
 hSrQGFfSalTB9+GfrhQ3UWOKK8vxnMzYk8jR52+wTFHRGFq1NJvAf67kEQhFg3erOLf/fbrxDTV
 igIWzOc4iyu1nh9UV2oVLsNzjKnr/cTvXrL8LHZYGKO/LjtcEaYNG0I/MHrvpwfeD5lqj4Tsx7q
 Y6xKIxYClIBVGktkP4Uuy4CRjikXGwvAB3sVh5GuuCyWXXfRgzlidSPggnNvOXkDp8kcVUO2+8Z
 yNEcnorH4tE6zJudpAA==
X-Proofpoint-GUID: RvAoYDGyBR-QeSKwb1Ssu7l1PZ5seMoI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXxx6gracXSQMI
 J8OqNkj/qb+VBIU3ninX/0BNO3xPJHgRcCo9NhH9MmJHiJMO2bI/yzYuUz+OMja+MZVZYkg2fuh
 ZtyhdtIzkTFDKq7HbOnmeItaJYvromE=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28e9ab cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=XyCpHQS4vb-vp-5yXgEA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: RvAoYDGyBR-QeSKwb1Ssu7l1PZ5seMoI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024


On 12/15/2026 5:13 PM, Konrad Dybcio wrote:
> On 12/15/26 2:01 AM, Wenjia Zhang wrote:
>> Crypto6 requires initialized BAM pipes and programmed crypto registers
>> before data DMA is advertised. The existing request path advertises the
>> input and output descriptors before qce_start() programs the engine.
>> Changing only the data/configuration order still leaves the first pipe
>> initialization after the peripheral configuration.
> Does older hw tolerate this, i.e. can we make that the only code
> path?
>
> Konrad

|Thanks for raising this. The earlier QCS9100 tests used the existing 
Crypto5 ordering, so they do not establish that it tolerates the Crypto6 
sequence. The v4 candidate currently retains the version-specific 
ordering and has passed all eight automatic full QCE selftests on 
Kaanapali MTP (QCE 6.0.0). I am preparing a separate test image for 
QCS9100 (Crypto5) that uses the same startup sequence as Crypto6: enable 
the BAM pipe -> configure QCE -> issue the BAM data event I will run the 
full automatic QCE selftests with that sequence and report the results 
before proposing a unified startup path. The experiment will keep the 
tested Kaanapali behavior unchanged. Thanks, Wenjia|

