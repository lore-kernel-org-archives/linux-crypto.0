Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045292;
	b=uEMD4ck0cmeZSDKOwCkRX/ysXNJvDAgDxm0ba/sm21mADZVpJjJDPC1Pu1Q1IGbtnFxn
	 KEKDWvXbXzgUxMzrODlUAPZfyb5GSE2omq60viU+Xa5eSpDQVe9eUl6XhMCZ3MCtaB2q0
	 H58XIa+6fPSbws/4ZsRYIwOqgmDoPnWqpkSHJEZujWyHpU/vTHIoGRqFofXsk61KrFqnW
	 z5DuSA6l++39pb9CJNxkuTFur8WfbUmkxrP99MoOKg4BZYUsoTAN6UqwYR8ex0vZgC1hO
	 acRVeu4GXaO/0/T0p3H5N6qDu6tbbZj30RSagdjaoJr3cD64jjkC8Iq1cxlPBmDKXQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
	b=e171RDRJkiGfl1IiPRcvATJ5WpbhCCXecWs1LDlKuAcqybTWnzMbj36uL1C3fPN1mC/u
	 zs557Cd8jZA0OjxONIg0sfKuaaM7bjJLibDXv2LnvLBfSd8hAryAA1IjrlcOslXwin/vx
	 cyhvVD4Teh5ynuEyzCpfoqwaVUtsRXNV7JgS0PZDoYKwNNn86FT1c4FouosRIENv6XqTc
	 vgN9H5OujnF5TXbXyPZZgtKO4J2c+ML/Mr2KN267elLA82IbHk/pWBOwBsFziSkNsEz1J
	 Chd7yBAUm3NCdO6K0dePI4KDGSW9HsO3SYwAd9+VBl4eNrpbT65Oy2Sg2Xgw8PnxPqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C1A606A31C
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C1A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8FMA2857848
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=; b=UqaZoDwPI+NkjBGe
	GAtn7eyEdTe/T+ZO9OfwE4ZuiZq1xkWPIZh2TwVfv3ulTgHuaFbnrqKf9EJiDaCX
	fs+wU6IEtt1Un8ak1umkXSjsoz6JWS6+VjG8XIz2DYm/UcHZLcdD+s2xXmzg90l/
	eb2rwLJVzbccHUSEG6Otv49cBJHMVhkDC/rNw/WCmpEROZhzwfCE99teTOSkTuww
	kWvFpJD9nqU1Vt3x0nGoMx+cRQcvpl7T7j/MbIMyTnK7d5AbisYRgcCC77+N/sMa
	frPBuiphhgH7G/YMIjx3AgTHLx8nGo8xfYEKqoeOTwN/hqFihnsgUxH2mH9mfX9W
	9vn7RA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ryd8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08491d837so55119875ad.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045290; cv=none;
        d=google.com; s=arc-20260327;
        b=dj1nZShU2Er/b8U2EhTkro1SZF8e0K2MbPhOVZHK3QLWU1lAGUjDEqpAc1ynLh72XD
         nMDe6/Q2jwB2bbE2QQPHCOM+Sfq1313tHIU7jq8fi8RkwiMbGr3q8+xq0W4bjw9KtnkM
         zCDTqQtVSOws/xX4/FIG4Ook/vgIdm5t3Ik38UKlVtnMsjD+XA1Pt5MoiOu9fchHtnm5
         0zMFNp0ik8BsrJSBNPqFPFScc8qF986mjrxgjhhfiCD5O2XcTpnDmQaYbH7Jm1HFvYyB
         7d1rHm2b1vBMU6bCSVm61PRvNs2zrnFkcswD77mmq4UJQxV7R/M3EHY6PIhE1nxpJo8s
         jbFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        fh=rwlPPM0FrUU+Yn08/ExarmrkmLx8aLRNAp1naoraLm4=;
        b=mAEMAXXLCBasEWq2+3Lo67I9fKLdjHpYO9AUX0bifERZqTl6D9/hTGq67jt8pEavDj
         XKLFj/uHuvw3lBwldPBumGH9jhArSEx0nd7NBzfIMx2XazqsxHr/iRpqXAzBfQlPeSwG
         ASaJNTSXmPUZbbHrfsqmjy4TdxRvk4oOWFPjC+uXy4I8aziJY4yPF3E3wsM/36VaquPx
         KS0pF0sVwaNiLt7T+C+2pwOf25iZwNHHHGnlOL08niS1aLxBcLeeYUb5gqRbSJh5oWOK
         TdCzjCSOuFp6t4yJLK5m/B4Nb4F65fDYF9szTuNe+A5VhuaVGs+H6kveiAcO+nLol3A3
         2wTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045290; x=1796650090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=YVKY+WmEi0PK7dO9DhODizQup+agETCKLaxmv1BfbGqNADu1reC9nKH6jPpqSmEXZV
         /kXih27M0nG322mbnL1acPuLxKVp9E+S83Iq5/Aj/SEAAC3Y/iyeZ6b+VnTEu0s1DPL6
         IPNbMRnPphNV7W3NGGuFTuIE9MDD0hfPu3QCkdWboshjyUzy11sEkZT3MSxt/84sa3Z7
         VShwFzzIR9Vc6HI9TPqze9sr67AZaKFZEV01DFUuROdHG67Y8LB0ZNU+9btiLKN6Ln3t
         MgGEAbLhbNlpCurrg/1k7vvE989Awwe/HqXWcnD7edDeiG6+pJ1C9q6cz2RsJZUSmqed
         qFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045290; x=1796650090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=kWBGJP7vxtWkInTVaaK0uNO2XWD13wejvURyfWvfHZtHpcoavD4AjKRHKxnLmoEVnt
         lRo/YP38W0zV2zAvAQUtUe0O1IHbE+x5/5NLqbknd5eOQVZqmAcHaTzg/ZvDGLYvNBal
         tkIp2CttKhNm/khhdWfFopF/Zi9NLFAMRevt0gr1ndHjKO0swngqbM+WC4A/vWqZGGg+
         YXBG6ElX64nTVe1ULQ1ZQdtnFVok2SlKkrvilffpE6uh8NxuQbLmkUCL+3gTLnt+jdEV
         vR9Kf6hhzhIuWKvQJ11ttfqHjy92cx/VldXQw3cWwCvtcVIu8u1ZWQxYKQLicyOT46pA
         yLeg==
X-Forwarded-Encrypted: i=1; AL+hErFPwsbrn8W49BqKC/tsv8MysXlZRSYVrmujlylLdPXAQEipHHN+xl4PFLXhWNRIbphrEJfGiK8y+DWZxFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yka4sc0+93I8guvi2TCGs3mWKOj22QqbTKsUVX9AmEBNTEFrE
	R9hTbTXiEI/PxWVDVuJqAe9dsMmvk7FQxmmWrQ9rKqwPhdjXwUKeOL9ZfhWaKee8SGUeCt+Dnzp
	4idw4/LboFjS1+O1kJwLUFETqq0wR7GbAAzi3kabQy1u6i3f+7H/jw2kQwAe5Ma2APERztpNN6u
	PBJ6WZs0mXQj4tvcVHGJId7SCT1fYAASTCr6hfEsJosg==
X-Gm-Gg: AZFdTZf64q+Anf2J7Bq5qNQ3+Vhdvuo+qGC7eH94yIHPtQDfYHRGxNT8dBFCsdJgs8m
	rP0YL8u8Xq08AsGjHs1DHHp00ch4k/4LB8tmAhntmEG7fDiOcJps7pDCagIlQNViEy2aT9Bjt6O
	U4LLE46tilIeT1FCbOAoCAUcVDe27STzVhim9ewo8vS0oIh+SK9ZGfeHo1+Q==
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f03f1d85b1mr263322685ad.19.1796045289474;
        Mon, 30 Nov 2026 05:28:09 -0800 (PST)
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id
 d9443c01a7336-2f03f1d85b1mr263322305ad.19.1796045289019; Mon, 30 Nov 2026
 05:28:09 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:57 +0100
X-Gm-Features: Aa3M54rbjHRA3Zhv2lyZgZSAzQxWigl1IktSKQF1xsI6SrheioVnl0SoQXLCtt4
Message-ID: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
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
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: e0hcUkgawWmdXeNT1rTN8YVtA4rcgPYW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX1klUEc2kH+Vy
 wcVK7ggDxBu4M8VXO+AZTKPuaIFwdwaUFb++MBi2qm0ZxcTTTr2md9UKfGLZ4NrfSmVEjzjrSCA
 nPgZYFcPcRE7hYX9eAHpuvmQmbEjLLA=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d79ea cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=gsPOF1JfWhTwtCD-0pQA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2U8En9VSTnPo
 x0gKiPhkhTUY3B3o8tk6FntZhwJGeGmn9og5lSBd8wYjhmOnYx/EeiG1oWuX+uUlDZ12prI+W3/
 3IzI/xZW5ZbJAjXIO/yKVnBiP7fZkwMzSuJ5wj8wRWtw2a8oH/hhWPr7/LTEM5IpaUzUtBLTZU9
 feEI1wue9A9hfXye9n2riczD9nJ8PWvlnKzP5EJT709x+g7mTK1ayrIjOYEpFaaEqZSN4MwoSGb
 CdDh19lLx9+FgPE0y8t4MrXLZHeEoNd5Py3pdvnsNYbThPVG2UmBFhuwfBTFzWQqeHuPaa9dnP+
 wQ3LdcvmUXW9rzIS/ByGCHSI2VcQgMhiFXaegnQCG1pRQtYB5kEbr8fIJQ1uPGl4/5q3UwO4VfG
 RaGLr2K9OWFqkvc8EetOZDcvNUDm8eecl65TnfbAfxpRjAbEdj4KPQR1tkb/KaJ/ursvUWLPc/J
 Y5CktK5e5eeQMs6IK/g==
X-Proofpoint-ORIG-GUID: e0hcUkgawWmdXeNT1rTN8YVtA4rcgPYW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 12, 2026 at 11:39=E2=80=AFPM Abhinaba Rakshit
<abhinaba.rakshit@oss.qualcomm.com> wrote:
>
> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Eng=
ine)
> using the OPP framework. During ICE device probe, the driver now attempts=
 to
> parse an optional OPP table from the ICE-specific device tree node for
> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
> and is invoked by UFS host controller driver in response to clock scaling
> requests, ensuring coordination between ICE and host controller.

Okay, so I had a closer look at this and I think a better way forward
is to start by adding support for runtime PM for ICE. Then we can add
OPP support for ICE on top.

To implement runtime PM support for ICE, I suggest during the probe of
the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
hook up a device link from the consumer (sdhci-msm) to the supplier
(ice). In this way, there is no need for the explicit calls to
qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
will be handled through the runtime PM core.

I believe I raised a concern at v12 as well, that the $subject series
are not releasing the OPP vote for ICE beyond probing of sdhci-msm.
The OPP vote is kept forever, which I assume is not really the intent.

By adding the runtime PM support for ICE, it enables the PM domain
(genpd) to manage the save/restore of the OPP votes at runtime
suspend/resume, see genpd_drop|restore_performance_state().

>
> For MMC controllers that do not support clock scaling, the ICE clock freq=
uency
> is kept aligned with the MMC controller=E2=80=99s clock rate (TURBO) to e=
nsure
> consistent operation.
>
> Dynamic clock scaling based on OPP tables enables better power-performanc=
e
> trade-offs. By adjusting ICE clock frequencies according to workload and =
power
> constraints, the system can achieve higher throughput when needed and
> reduce power consumption during idle or low-load conditions.
>
> The OPP table remains optional, absence of the table will not cause
> probe failure. However, in the absence of an OPP table, ICE clocks will
> remain at their default rates, which may limit performance under
> high-load scenarios or prevent performance optimizations during idle peri=
ods.
>

[...]

Kind regards
Uffe
