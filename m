Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326043;
	b=BJEaCBo6JMCpji03RlC5fKS26M6rRD59VzazufMpmC/jjkAWonNX1TJ/gLgddqVFK3fL
	 D+um3ZDGXAnIM2WkCEHWs2i4ETkIALVKRLR7JuUdK1Ph3zYWO5i2eWsDMIYjtXKfBFjR3
	 DJN8cQrU0Q8BmUmIQ+qmBJpfowfwIEpP4HpxaPYctNwqSkh6J2vJxN+wkqG9Kqvr/nIga
	 k8a1RHudYwMouVO7NWGsvlluWm5YjQXbpq+F8wxm+TMVBDt53QXKdQLBjXiqiac7Pdijw
	 MZsLJkGewG6p1DNYxdO4EODRd+sUJdlFWwI/9809T70QJA0a7L//6jGbrhMgXZSBUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
	b=K8GBzp5xrpeE0D8s1TqTj3c+WDDNITQXeWhSI3KYHqNM8BMlGiJqLMkFtNHWcJlrIdTX
	 Zio8X704an1283kQNqCmoAVV9jwc7o+KxxwQwL8/DKLv7IYGybTwXtJFXhiZuyq5v6Gs+
	 1EXtjJvKPPzPA4qvjUoUKoj+v7HkZyamI7E7wJwr2lNyjZ/u2EHzve9tCTaVENexGnLz3
	 LQIBRzr2y3aAc+o17IGn0m273oAKddysqFTxW9ATu2eusiZsKF/nWp07Q6z5lE8Qnv2TC
	 hvuRk5P/raccOTJzVsNpmlHLBur8DpQzJiQmTQVs3vkQBEvxnkv7hMQL1jJ7gumxiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NC/e+mh3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSQrzqII;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD798606A33C
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD798606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NC/e+mh3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSQrzqII
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Ge6H726361
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:14:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=; b=NC/e+mh31WqBJsfY
	QWkFYlMtO4im16ml5lsG8QiKhGtKHwz083N2QInHfMOGf9VcBIcgVjDCV1RGDFRL
	0xhx3HuOtmWPHmSBfEzX1sCV8MvOpRINbrnWwfdreFMRE0t/j7ocme5xSjMIg4zg
	DGMAFpt98c68FyItLT9BMskWqYmgv0f3onYOoZbnWDgSKvtMXr5YlSxOZAwsF6Rh
	OsTPJwGQDoW3OPTdv60wODh0rDvcKKwgeNtI/SlDs91lTLMDHCM/UISqOsIq9Ixb
	fKnMxrPv/UcHz1XBekJrlfxB/ZN3u4AF50NJrB64KUl8/1uuMTXmC30vEyNmydpx
	8S858w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhssda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:14:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso563041cf.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326041; x=1797930841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
        b=gSQrzqII9xLILuF21FpuO9q1Ekz6KJ+xjsmDOW4hV2jOT7FKB2Uzhh9dsGqkoVEtbl
         acRS1qxPXzOw3cB2I/QEr+JrjH7t1A/vfSyzVWgqjFYa233yB526DhGf1i5j6gLJb5aE
         O+vdT0aQ7uh9U/Pt4UdKewRg7zh+gWlDyfKJmVvvjEIVCFZ4RwgSFIWRclNge5MpuONe
         KJntVPZ6kva+vrfWSKXnIsiZZQH7qXRsD0IUErL/3cw15q3ScLWLoCIL2V51h91m2/b/
         Kk3Doms93mML3KkKXm9WaWbklxLGjHNPTmtOEPxeIOdQWOQY66UF0LEzD+mMSzc4rAyU
         gLGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326041; x=1797930841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8/X0Pb5ZqGkHq93DU2SJisaqa+IpumnPfs442FJ418=;
        b=QtqIkMor8LFrHLCOMsNYtlsZ9t0EGnJfJtIMK/wqVwJcvdesOOY0+SDDUkhlmL2aan
         8fuWaTvR7bf7cJEG+68637m6aVl982xHKZHr+xjoXL3fIO+ED2p3d7jBt+az8MLTUe6M
         CM036NY0p4A+GLf6t8C07tMZyac887sto/c+RisprbK1MmXBwLGPYwo6xkp8KWfFtbyg
         Mi2lKGdLkGtOCrYvChkRjgbJSvy/Zds0GywAnE+KXJeGAXSCc/8e4hvRCoviK/zx19Te
         gouPvtO5wk/UNo/cFhnK1DKWOnwy8SnME1qW9tlSckqrlXyuDJ2G967mb2bsDbAZnNNE
         kYQQ==
X-Forwarded-Encrypted: i=1; AL+hErFufPSNXHUFeSQYhjv57k191KN92ENH+RUW2ZVIsT3BJVBrk+wm1bCcaBDwhEtBpwLRiswVe5+lnjRajFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+S+umQwnbuJ8c6rf4t0AQOL5uZz3VyhFn2NiZghPCn93s02hsf
	UK65GJlS+8PmLPC1kP1PbdYknGie2531TG3xYq8cmD96J4QrCvyFKkakalkZPpybpVLTJ3+ZbN6
	bWUBK/dhVRfNFhvEi0tdVLuD+YbrEI7e7p3poyWgqaiumAvziJfPQhw70PFz1gPzKLrM=
X-Gm-Gg: AZFdTZfajCODft2PXfnYdJkj78nlM8vMhDcx5NHD54mX9Y5CvX5fGY//a93uwWpullr
	TkUAwD3kvayVkRRIfpQ6AMs3UltNw7Lf5I8C4Ajk+skpHg0B4RNK/UkgeNJWBJEqBSAPVJkI3+C
	9CtkwYtWsR8naL5YuVWFX8A+rA1xaihWXzaWqtTdR66jspV08mApOQt++B72x1pvsikQCbcwwOC
	pXdaDWl2UIcJlKDQx+5bgEFGpehY6Gwuu6uHmDT3fzcLjZ6FFKZZv4o7zmeN2U/2Z0IZSuXXhdN
	bMaKfEkv+pki3GW5kfKR8wV+wSvHSAMAqa/IO4ZI1rTukw80N6G5rrFnAtJ+cC1MoaJaGprie3+
	1wDd58NHK5tZPXScFHVgNpaTZHV05fNGJq+pgUd8fnrdLoDrVX2XVfLKqlg7Kb6VvyXKiqzc=
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr192673691cf.5.1797326040925;
        Tue, 15 Dec 2026 01:14:00 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr192673331cf.5.1797326040494;
        Tue, 15 Dec 2026 01:14:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm490652a12.28.2026.12.15.01.13.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:13:58 -0800 (PST)
Message-ID: <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:13:56 +0100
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
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX0fgTPJImxgLy
 0uAhWyhGFoSQmMm8hltn2Ei5fkm1WmzcZ1LVy4PF4liSpOfBFl8w47d4ttGJea+dNTdcQhgpS0K
 TTZvpGu+szfBKj9mZ4A9tm+06zYpBrPg91TosubW6XOtUMny3vaCJeeTTIs1/l8wz6ciGx+gwL/
 bhgAzj4r8mtIs6kYSs8zWcPvpRTbXRfRjWwvNdsM6cOlgBAHsJmeTDtxhaimMEVIdZcdog7gyVR
 ghSI3wcmCuVPFX7q46Hwommh9DKjQQVPnSejW/QeWF9PxzL4kiQVtSCEHQJq3fSmOwOhYHZyv4K
 33BmlIGDj9los2aCAJ23Se4OCmVCWCm9gcr0fb5EErpBllttt9MFiAXuOSBT5h+bZwhEWDBcMfp
 oLa8rF6xz4l9pWllcfEN67B6vlgl+OnlZP+zceze1O0ftZj9iTxU5EwoZA1ricHFyA12493vNfk
 YfEijjhIpEDwAsrQcFQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2104d9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=0eceOP_0dnPHnxLJ_okA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: KARyte4aZ0g6AZDPqt7BiWDL4QICRg2K
X-Proofpoint-GUID: KARyte4aZ0g6AZDPqt7BiWDL4QICRg2K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXwbuGBJOgsKne
 vKIv4OaeY10DBxmWy5G0GanqHQL+heJoY0HObm4sgkVPCy3ImqEKOkKv153k98RzhDZai0BlmGu
 lH5ew7g4SA26fZYf89xuC5NCidfF2gE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/15/26 2:01 AM, Wenjia Zhang wrote:
> Crypto6 requires initialized BAM pipes and programmed crypto registers
> before data DMA is advertised. The existing request path advertises the
> input and output descriptors before qce_start() programs the engine.
> Changing only the data/configuration order still leaves the first pipe
> initialization after the peripheral configuration.

Does older hw tolerate this, i.e. can we make that the only code
path?

Konrad
