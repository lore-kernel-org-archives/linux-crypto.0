Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326196;
	b=uaQvuSQt0InzpgS92Lujn384/9Y+fTY0sxEGMC4/boWGut76Ip8wybUXwEUKNG7WV3g6
	 8lfk7jnYtUnVgtPTnDWzMjOtxsQugjKcsht7C15BA/9xDaPeqTKNpW96P9DpJWvEpIKfW
	 lytJGNPaGWVwiCWnHKEylP74itXoDYbLUbDkc0yc5epY1iwVl7rAYFMyLU6ungje051I9
	 92TLshiBVo23Pxh2pNTN8eWycwdYobQd4JXb6lhHmuRLH4L49jAaDDvGJUNfReU8uQKum
	 DJ+5RaYqnz+/pQXQ6hLsWp3UOWL2LBmoVw1/q6TrTntfqF5c0huqJ6Gfq5Ej/2lKGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
	b=edDYux5FJg2DQa4jcDE9gJ6V/X6a6+9proRc+6pwprIK/MtJWH68CrApCL/uTJuMXk0n
	 2+Cfs67gjjIDLYB6Mw2Tt+tV7ghsjPK565UrxTyfhLdEp5bFFEtkR5FQe+qrOi1xu9RRp
	 jFPrn6OPRk+DtOauNv96/EXNIpCYYrbYKNKhSUyQy8SWE9jZ21lfKQAS7OBkoqfphfNjf
	 oygDJkDXzfSttYGZ3m/CCKE5bQZo1J3mv6mCUQxXSQORB4T1SkOuLBvFfDH1/yzqCH4eT
	 Y+kYB89yCL5mJ58UCZxcCGkAS3l3QdDuvFfwUgE7QU+1fNOMgM1iifgKPDZltKZM3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bqWb+/+3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/8Qtq/E";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A3606A33C
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5A3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqWb+/+3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/8Qtq/E
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2bj2433872
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=; b=bqWb+/+30aC49c9r
	WThO1mXlAk4j8IIcI6qlj9SNNX+ySZzhW5r3oV2GHCaRdVFlA9XnGWxW9kZ6Kc6+
	DryelURJAgDt+5bFMISpzCcdDwdsS8xvQYCINYKz62Wijqa48j3VwumjwDlfQLBM
	M1iIvQa7qGrp7SL6EioKCLmQsPa9RuAstPXWsQyHqpgc20bONk8h9AlptMpuSjDt
	tOnv5V+tpXVtWxWbU0lRdjuTaI3SOQJ33LfwdfROSMfRxgWv7mtTzOYtmrPBU2Ji
	PW1iBDxHgMY2bIo1VZD+4ciHsSyBhPZCikLqop55/fL+M8bMu+52Asz0lRTzwfsy
	qCOKgg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0etx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 09:16:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so674611cf.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 01:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326194; x=1797930994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
        b=Y/8Qtq/EaExhHFgEjLMi5RdiUfH/HzvWlWvX81aVhkhFqePc3srzGYMGhIjO6As1yA
         cJJFz5heGkVfBahnhOpFxBSJuQV9U5Ld9yhed6HUQBA+hTjqsNqtw8c5AL1mYYscmIt/
         5UHALT3ygjWGF18sZHtX6Wjd08OV/aihJ5nIVANhm8iEy5If8bCuNcD1M2TC6KjEY7wj
         EQwy5gcbDh+qEdUPrLPz0pnIkWX4i7fmbyTpEGUyyH/JOMb7BAsM6SmsWesZuvksr8Ap
         UqHY5Q+QiwfwxAym4rAxP21mW052KqyiJ8A1gp4iufXEUt+6Z+lNF5kB6BEtKca7Cgei
         Q2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326194; x=1797930994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
        b=ZaRJZCBVDkojv0aYy4ZeF14mYojqNRbgP60y4Fhf0ZaY4pQMUdC7DuuoFuyPGUBcPI
         dj+LwQjUHYvi4NLnYI+4zJSmAKKQWFBlFcAzvl8ZCBtF92gxmi8racjMh52v6E88P+KX
         r/5pAALgydyX0OS7ressx6AVmfaDbqMzHwFheSDt0eeL4ZDszMW8pIYVOsXQySKF8Qaw
         +SwSwhH6ThSxw4rnk9jrrUpehkcDZ1CpTDDCHnvD78SwSSd6U8bTFUQ+yEWakY8MT5e/
         Mz9zmVlQBiicQStmiDeZEWketpDRUAZX1OEmX5QhrlXgiOUTLBolGN1GO91qw7LhcnCp
         KQ3w==
X-Forwarded-Encrypted: i=1; AL+hErEvHelExZ0uTa1HP7YNcN/bZfxVNf2zug/9QagUWHtFrwqzW2178OajGkcaRW6f+jol96V9LugPbONYk3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fwVgv9NOX1XJEVP5FOobj1/phyZmVmd2c5/pEUST+zQa9IrBK
	pCVC5xvb/Wk5VrJEY8deJ/TFs5BGaiQUaDXMXGNz1gJhGFthHMYd0lNYuv13mrApD/u7yJYz4jt
	iH6Iq1ZKhm1OP7Z5ZCso4U/g2wkkg9/P5CQUdm9fKHL8m4dtZfGynwGYEcr69taUNikU=
X-Gm-Gg: AZFdTZdLnyYvkyVqqgdcSZdMF2hAb6ofvEYyJFFoBm9MPsR5wlF4HRJvKWD/AiZa1dX
	L0j2nxhC8fchSo9MK2q/HcK87HJozwHx1oTKXThcCCImoerRP0BstN3d69j2sJmJxSVSbFA/q4V
	LaO0Q0Kd1CLbC7oaiyYHlchN8H0594Y3C7hlObDOTzCv5Pcst/euAmjqeOXNj4uZgWdOmzm1zfl
	76ePihUBz8JxBRi2LeDu22RmI0R0ASv4NRBn6IPNtFIi2XW3bxy9agT6stIyLIVj4zaqg1xoL1g
	KKXzAPuvHtsDC7xC1ImX+so0DwtZyr0xtG9r3WlkbO6Uw9b7nkmI5+VGXNd/jBsBClwV1w/5gww
	bjh73FH3t8QIRKL/1ypn//VZ4R2HQC4IBLo8vkKnkH2M+ObfZ6/zQbSYZX++NspsSogna548=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30159011cf.5.1797326193839;
        Tue, 15 Dec 2026 01:16:33 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30158641cf.5.1797326193256;
        Tue, 15 Dec 2026 01:16:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791a2c1sm34945466b.85.2026.12.15.01.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:16:32 -0800 (PST)
Message-ID: <3ffb1ce7-9785-45a3-9c3f-78f2e6cf0431@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:16:30 +0100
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
Subject: Re: [PATCH v3 1/9] crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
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
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX4u677EUjQ1ov
 Ll3dcX4jXAvmEQ0wL/UY+GKWn8Rr/PTGBILAwwdoJ8AtGDKyd1pkcsXZ9vd3LlE5zJTbypaOitT
 M7mC4z3N2vTBFQQymvB0Ju/pKfBEef4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b210573 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=1rndLUncH06n3UHbdhQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: GgyesVIPr-_n00Z0yXJ95xULHpw_4wZO
X-Proofpoint-GUID: GgyesVIPr-_n00Z0yXJ95xULHpw_4wZO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX/7bQbgredHDi
 LCwcWOz7lzuGxdYgjJ7sd9RzK8MYAhZIZnckGfS4nWUzjWz8bWw5BVkb/eklQ/ACTVDGXdnrV8v
 gQOjGyXvLbtCJ3HB0gw+VyVruYNnoX18HW2wrtLVU4YrTzLGd2MrA2reb9ngO/PQe9ocTsQekEc
 wRHm9ry2GVgHfusyLA8t3svTUHpG8CIipq4TkQHwhgyKJ6AIOc4MGZB8EPMBppIywgDZ5SKa4Yc
 Un+hPAvxUr2siTsYmT77EaZvEG/fI8PjkeL95aMCxxxerxlsmwgzaJvC5cqKwFSXKyMYvo2A5BU
 FshgJ3ZxRrzNccgDycMtRiWDoy30UrESYHIApB1CuE+UUk6WUzGCyRLliaCBh0QXUNQ3A1qs2C0
 yg9SJJybz5UJs+FwThRQhjxVp2NYLoTqsFbLWe222dRz4nJS04SbQ38cpSfTFPuO9ZRAr9XzOLE
 5QurKd2Qd+KrM0Ym94w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

On 12/15/26 2:01 AM, Wenjia Zhang wrote:
> QCE 6.0.0 requires 4 KiB descriptor FIFOs for the QCE BAM pipes.
> Programming the driver's default FIFO size can cause an SMMU fault and
> leave automatic crypto selftests waiting for DMA completion.
> 
> Allow a BAM client to select the descriptor FIFO size before the pipe is
> initialized. Use the configured size for descriptor placement,
> wraparound and consumed-descriptor accounting. Request an intermediate
> interrupt when an explicitly sized ring cannot hold an entire EOT
> transaction, so that the remaining descriptors can be queued.
> 
> Read the crypto IP version while the device is resumed and select 4 KiB
> for QCE 6.0.0, before any pipe is initialized. This also covers Molokai
> without depending on socinfo registration. Retain the existing default
> for other IP versions, including 6.0.1, where the constraint is fixed.
> Reject size changes on an initialized or busy pipe.

LLMs are useful, but what they output should be reviewed.. Please
rewrite the commit message.

Konrad
