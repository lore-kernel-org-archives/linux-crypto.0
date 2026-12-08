Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720638;
	b=ZMQCROeiMypqyuDSHby6fM5E2HEMu5b/ibklVPCWsJgcVp8Ayk5KHdF/I7zGXu3u6dcp
	 TbaPFM0IGOnPt20GOPfKGFkpJOP/Hco8Uj5dbIJrp1AMn6YmVeFkopVnQpFtcxXQsd958
	 rfWZlft520d1P9kJ0Xv5IkPSmzJrS0DZ478B9XWBGlXf/a6F8WJRPnwPrrHpj3+H4AA0D
	 12RouJZ/vLkSq4yu32QUUoQe4QxrYF2kjf3fyq+Gy+SMQBCnYJYqAwRQlmzrfQ4ema+eZ
	 6wFKt5JHALPZj5l5WRwhhFpTeftYLxcc/lel23nD3dIhyq+m80Cc7QMjkVIVgQAJRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
	b=hLLEKsluo4FVLVppxkTlDSVUI1Eq5BQRFg/r8kKla1S/3kufosvpp0MH/Fp1Vi5omwJA
	 k5TgMBuzk25VaayqnZqiVoaWgoUmqLNUmPX6rOQolLSyNmNgsNyxeC1fHgz5MU2puT0O9
	 mtINfOk2ulFZtL+tdbCnF38Eqxu46djrEaeqYzMLH0ZpEEZyE/czj3E+TPK6jEpNryxqg
	 v7dQxKusOn5uYfnJyRCiRRRigvxaHia94tALl4KKsi4e2ilS56gxeGyz1DRfx7/zzDean
	 rO7O5WeLHm2yotCizlrWNGhXMs4BhZ0lPKbVwkIaJF+5fxIO/NQAAWfavSUXk1bTEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703B7606A334
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86PSLB2547890
	for <linux-crypto@vger.kernel.org>; Tue, 8 Dec 2026 09:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=; b=dpmrb5s5NRtxALX3
	s+LD2Mc8fKiiYEDIaJwHrtZqr6mZlgjEiiAY4GU3uT9s+ylFyZ3KKxR9Kq2wibYi
	muKIXJoYkYpnSSIGl0yQ4XXjDgOJSPSEcy/A+VR7I04aPanEn60lGy22AX5LmuVi
	aLpMhsXYazeYaAb80pVw8wLxSRAto1tfzHGTcOn2osWSAeM5SHetm4xnTcX3iACy
	Yk2rz4KUp9Y+5wcPl1GYdThhCNqd2a9kmKkVV5FNNIi/P0uroh9Pufs6X/PAw0sB
	3g+cP1uAw+EEF65XssT5g/hAI7XzTOxL0mgJ0cUD+PcSaRqU2HSdIcPz0HEyTChX
	L1EmXA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3awhx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 09:03:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso3615163a91.0
        for <linux-crypto@vger.kernel.org>; Tue, 08 Dec 2026 01:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720636; x=1797325436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=VysjXxqUgHlSFzLpdcW54TSzkODRpUeTVvaTyPYkzvcHmLcPNRRmLXfS3pRC8hQvUC
         8EFI9wbvLJJhbRVFJ+fC/I5o7AYtaqcWQSwFjKEReWawP1fFY0CMN+p5NL8UwupcoKk7
         9m5+XkCAsFLHOpA5kxIVCNB8UI76FQaK08VrQ35GPy0XJLWiVQgITOS+IeqtFqiXJl2A
         UbYuRUF8xkEyygSo8IQOnYCSV4bnsby6PDMqWresgnlQXvXWp08VN8qu15syRAPSc1ay
         GsZVEH26FcYXf8pjE9H3SUgygrdAdFnpJxVHVQ+7CnKGF9HeYVa/p46pR3EsWNaUP6Uc
         pipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720636; x=1797325436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=HM35dk+UTDoskM0z1hsfzfOpD5ZopYGM1VzJsQIDCcNFfJmO3kTtZdHmntkzfA+Qy6
         JUU8aYf+ExIxNd47QDnJuJ8MEugkUed81R6hLkgLQgWZyq5yEIvtAOnopMU7rAH+v5dY
         /Vnd8My94ma0rw9enjbfOBNxALOGTNm2S0GmAvrvTC8TKxUij9ssIVC/9VQq+r2NEMRJ
         BOKn3BwSfqNxQnhG5xbpISkjMxAWfcAjq2JJJAo9ub6tMZCj5CgOTvvud+uDO/7Whlqv
         NFGGRVqLFQlsqB9mIGlNpdVAIrp2MikJ7tZ7jm127QZKkpZhypPkDSFDL/tNSViXSJPc
         Rj/w==
X-Forwarded-Encrypted: i=1; AL+hErEkZJO60IizRmRrvwsiCSwBV86F23ohzuZ+tNfs2cIIf/TSrKgfLxDRjBjqPMEOcJ8Eiw//267JMXO98xM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE01HWfpOBvFCAt3ocBiSiLvj9rr2lf2cNcp5jLyXmx6uSWgx8D
	vg6YUemOS+dpwP3ZtqHT95GUuH++WgCRSRr9ukHp+1hncDVKDiag4qCkGnCts2+QgZISzyGgdAT
	ezYS9LN8arG+Fp/ymNYQPyC7A6R1AojhMKDAo5L9/sLdO02uTrJH17WlWO6NyHj1tyss=
X-Gm-Gg: AZFdTZfI46IYq5ritRUFUFjrLldeAFeYjxks9jdQGVgKogIFTKqHOFk5JFdccxXiLYv
	T59tOQQ+Gcuvi9RKLfmgyOj3W4xI5mIF9IPhaGVPi4BmOMavNjih17D6fCAMVDx5esiG4Ka2l2t
	T1thHg3ihnZzE6RZAIeJoe0gB9Q1+fGzKiUiShz0Q4bVqrG0MnJLkHct2J+dkRleTQUGBUcIZiF
	ApYuVlRsIDPdTJ4OzanAKZxXQl4pTvqluDBupC8KL3j5T4UpZWec+vb06AP+25O/q1hEW43ZwTG
	CP65Of2bdG5yho0bzMLt37ieeB9B6ZzdIj/ltbmoSfvS/rlrSIeI49qeToRg5vWlOZBgzf4QJ5Y
	DTiAQOZFObsAZ49PYVfhep4BFlOm34Q/xLdMg4+aj/LnbMQW7pc44RMDjqPacpkB/zqkbpbVdy+
	T30Us=
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820064a91.50.1796720636047;
        Tue, 08 Dec 2026 01:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820032a91.50.1796720635568;
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3144386a91.9.2026.12.08.01.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Message-ID: <d7ca4c6b-e829-42bd-abde-78c90e2d1216@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:33:48 +0530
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
Subject: Re: [PATCH v3 0/6] ICE: Enable runtime PM support and fixes
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1slRNXBDc/q4
 E+8jPkFfDI6CRXGGI+7ADBAwexKCsJJidBYMrV+r77Wynd+8RoahURlEHhpNfR8nTAzoop2ZWYW
 t1Ekd6Nbjtw5c0OLymYxrTbXCgDpSL6KSIxZw3bt18rHzc+6BYhNbj87rXgSwz6d/4Cy6hg/7do
 3JHnjDABITrlT08I6KyGmeCOQq7vqb6cNGW6K85nWo19lpYffqi3rqOstwWBwydAyAfWcSMeHMq
 E1KueqolfhCr6JPSE3wEPGwdwAj6VgHERefIzb9Nv1AlsXrQAMboEXNnMVPU+67ibaQAou3sDuk
 lirGil/vmFnPnwJZfoK2N2ETHZcPzppHZ4hoHnTuMXwc3g9T02yG8U26RkJLh5E9e/3rOoIw8c9
 JK/0Wi1DhUXJPDv5Qpyb4oaHm/cM459zUUn0oD3pOXna4JewmFdhcpKgOAX71AmGGA49BwRfXI1
 rlQr9x6vzEYVZzjSLeQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17c7fd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jNo4SiIz331UeuKwWMIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: nXDuHNV71JjnhW3sNroKpvzVgtsSfI8B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9DL/Nl73KYgl
 Cbbtn2VUsyBUPA56MTHiBglErGtyf4Marm1QbIEkWTb/Wr8NwtXWIzcEMpFYlab1j7g50HUM9Pf
 QToVK3AoF9SEAI3ycjNCaJsjV6hpM/Q=
X-Proofpoint-GUID: nXDuHNV71JjnhW3sNroKpvzVgtsSfI8B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 03-12-2026 17:52, Kuldeep Singh wrote:
> This series fixes ICE initialization sequence where ICE is modeled as a
> standalone device and referenced by storage controllers through
> qcom,ice.
> 
> Currently, ICE driver enables clocks during probe and keeps them
> prepared after probe completes. This keeps the ICE clock voted and
> hence, any key programming call from blk-crypto succeed even when
> storage driver don't have valid ice instance.
> 
> Add runtime PM for ice and link with storage consumer so that PM core
> will take care of calling ice suspend/resume sequence. Post that there
> will be no consumers of exported ice resume/suspend APIs and hence, drop
> them too.
> 
> While implementing runtime PM on ice, I noticed couple of other issues
> like core clk left enabled on failures of iface clock enablement, and
> require polling to complete hwkm bist tests. Make these fixes along-with
> this series.
> 
> The sequencing bug i noticed in initial versions is fixed with
> device_link_add as ice clocks are necessarily on when storage is runtime
> active.
> 
> =====================
> Merge strategy
> =====================
> There are fixes in storage drivers(sdhci-msm.c and ufs-qcom.c) alongwith
> ice driver so better to merge from soc tree with ACK from relevant
> maintainers.
> 
> Validation:
> - Standard and wrapped keys
> - Hibernation sequence
> 
> Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi,

I am noticing ice is becoming difficult to maintain/support 2
implementations i.e legacy and "qcom,ice" standalone.

As per current behavior:
(1): For legacy ice,
1. ice clocks are controlled by storage consumer.
2. With CONFIG_PM=y, storage suspend/resume inherently calls ice
suspend/resume.
3. With CONFIG_PM=n, ice clocks are always enabled.
4. ufs/sdhc ice is part of storage DT node itself and hence, enabled as
per ufs/sdhc enablement status.

(2): For standalone implementation(i.e qcom,ice):
1. ice platform owns the instance and provide to storage consumer on
request(devm_of_qcom_ice_get)
2. With CONFIG_PM=y, storage consumer controls ice suspend/resume.
3. With CONFIG_PM=n, ice clocks are always on after probe
4. For UFS only board and sdhc_ice being enabled default, keeps sdhc_ice
clocks always on after probe too running into power compliance failures.

Introducing runtime PM in ice for standalone(2.4 mainly) in this series
is breaking legacy implementation(check sashiko comments) and keeping
two implementations for ice and *managing* them is becoming a burden.

I see 2 options to fix 2.4(which is imposing the major challenge):
1. Selectively enable qcom_ice instance for ufs/sdhc in board dts rather
than making ice default available for both storages.
2. Drop legacy implementation and adapt qcom,ice implementation in DT
and keep driver changes to support legacy ice for backward compatibility.

1 in above is quick to implement and was already proposed here too[1]
but suggestion was to keep ice enable default and disable clocks after
probe.

To achieve 2 in above, it's one time effort to migrate existing legacy
ice DT users to standalone implementation but will make life easier and
have same implementation for all the ice consumers.
If not missing any caveat considering backward compatibility(old dtb +
new kernel, new kernel+new dtb), then I'd prefer option 2 otherwise
option 1 is straightforward.

Any thoughts?

[1]
https://lore.kernel.org/linux-arm-msm/20260629-ice_emmc_support-v8-0-1a26e1717b85@oss.qualcomm.com/

-- 
Regards
Kuldeep

