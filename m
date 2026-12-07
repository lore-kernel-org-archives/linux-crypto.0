Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645945;
	b=JVWHQfndDdGUe9DTfTafgjoDthQ+AXkIYRB2gXiN8n7HYrVfNiidtRi6fxV1Yj0cO9hm
	 UPaCDSROLRqkGkDXZx2EP3ETCBj5CWmVeYRGEbfVW9KXy8s/ZZuCk2pLJUMQC9EQuuqef
	 ietQ2dP63YF4aA4TWFu7SMgSgx451PkWlH8Gd863VSiO6BDK+WMB1JM39Y1f08eK/D7m5
	 02FYywwEAI38st4HUwcgrPchK7uJLqMDB1bIZxEbJQJEDaVNaSUbJg2qZtXMim7OqbN70
	 Js5C5XWqHp0sTDeBfSV794SGhsKaIeLKVk52eAQd792aywlYe2AyCZimSy8sm+gsisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
	b=nBzaoOj1Si3jC4GRFAOhbac+M4qnED31uXv+X065HrBSIeZN0AomDVQW9UdJ5hyVC5t7
	 8gPF+xQ4f58os7x2v02Rh6d8z6g1hhu7sR7pS3ofzhLbhPII1jWbH9xs+l7LhzSFV16p4
	 ca/dgFSqj8UWKXPoR+T8HOeCCXVkB54Rl2tm+j+7sMrE8jStFN2Z06G2PYeoXX226Ff3d
	 8z0ALNpnc7HIcRovmjD7yeKfzLUqgYKJYuy4c3PVO9F9v1n6GQ10rW4YJvhi8PAC8xuDC
	 mD9GXVUl221EOfv/owLytnxQR8yx4vKV6R8FtVUUYpi2KhwPnzZ0uFNPVIgqG3v2a9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cjt00RGN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BFF606A321
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 12:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BFF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cjt00RGN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQEB44162559
	for <linux-crypto@vger.kernel.org>; Mon, 7 Dec 2026 12:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=; b=laAb72v1B1xOvhpr
	MUzs5b4WVjyNaLRLWtlXNE+G2ZPFgLL8G18mijDIF0Aus4mZRdMh6OL4Uw2NAI4y
	r5qtLdwX4FOnk+eBakRNC9JgEb0yJk4sD3F6qIWzpbuKde2aqzhDDcm2UlsvUoOE
	wZubjJnlm/2A3hA5XEOZqKX9Wx4cwBM3kMKaAd/DLyyP56rxDBcDlnzFkk+wBtJl
	b/0GrpvKFAW9K/Zr+LQ45mN9K0LrBsy2hwcA8yIjwZJlgRcVpEPZ89y10Zy/KzhR
	c/Ubn/XGcFdP3f/QKrlqPT21Ndqi5seSdrqV1feHT59ACXFdffSLRmdoke5pRxnB
	GFq+IA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0g6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 12:19:04 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so5862011cf.2
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 04:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645944; x=1797250744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=Cjt00RGNqnpb1o+gv+hzy17e6jA2O8PxB70DRDWTUaRtJSUpLWqAX5yAquP8TOwNrx
         vvCvp0ZGgBGLViIwGR4Mh1HFV9tvzcjqfaK/LRcSpdWzj/60fzNTuvJmKEIiARXME3U4
         DKBvrbdMI/1hOGMfGZqjmBdQZ9QEfoacynhAceoCXzYdhfk/6hNvfnvfU5GC49K02wjG
         lhpwZnbRDmnjTsh0g/dLuTy5M0rt3nZSgaVwMt7Nu4+F2G4mQ3Sw/SZISMB1smfV2eSL
         dE0hjzYcqrY+zp7bSbMCrvFFDAQ6hRVVZy5IPHppkrH20feUfDcDoNsbsp2bhb4K36zG
         pzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645944; x=1797250744;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=O+rM0bY7kEmOyqUYF8K3aYNgDJ6+AFqNQsNim1ofIjzyrBD8P3pQRsKzxbfGgLxuJ/
         k4c9NbuVokeN4VJxpmw+5lbGHAkisB2SRRUwxIP2Ig8QTPMq2IVUW66Hxmk2zD+YAsUk
         B0Qxl+WFPBHQVOgpTZx8ihvBaujI6aquD4z8zMpsmSJYRMOuHRMBzaDf2EFyFHu2GPD6
         a377EyA+yhzTdxWq7b8uQ2UV8vPZ2VCI67X7t0JmicCD8oNG/A/iq5CXfLcsnhJMRHDg
         i/u6uEwDiezS+j2UZ3NbP6cdVTZANTC72cgmq5xIZhH/0q112RnJWnMLAs8qsPi+MIh/
         DWUw==
X-Forwarded-Encrypted: i=1; AL+hErGiigQhi1tbLhvmHq25l4Bf9n5MUMSv5XdMoB3GOoQAzHzWG0Kliy3iWU4ZCbk6dmYT4xo4L6iw+htGYmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NG7CspnpFIoP1E47brZOCp1RXbJ7lQebLuxbAGjuBjgyAIOU0
	aS8IX9SwjfKfEQloF310dNXCbz3X4JOwppnQofpcjKS+iO+OCUY7Gi5IfOWCRHaGt4MFSgECyuv
	b5rwepfz+83uW86CQzCWA5qg+eO+gJb2bOFBug09NLlo3Xi0OU6YwWESW49WG1Fk6Gr0=
X-Gm-Gg: AZFdTZfEV8mN60VaUChS8tUsV0mGuuGGaZOPm9ug+99CGR7Qvp4nUVeg6IO9J0vWGkI
	i/Qo5OsSn9sgwOq22PjypgDwTb3s1bxh9HYEQRIxUKTOGUfltdCd6+G2oMhP8+zlrz3mFEN9/dk
	uoDqqm0Ca/O6LQgblAKXJbJkmo8I/pT3E8qpZ4/jV8CzKk43Oqe+e5Lo0fvNDcdFhj10U6vDLLw
	rO2Xa5OpvXfUsxTahNhwG4Gx4a7LZWQTat40zt+s4NL0Iq7kHeDaWGXe4LKFIkJfxpEkcoOcEP4
	gPjkOdF8ax8uaYOAkSTGPBBFCi7fN7eMZD69EERZDof0kvyhCOA+aqeT7as5QVAsGkAgV7BAduP
	IOb8sZBVt8Fs8iVY2jqkts0mnFfbjVjhjoxpFB5+iYsVXk0lGhiCVbewl0hD2H2XJbXCs2w==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122311291cf.0.1796645943590;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122310851cf.0.1796645943055;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526bdb581dsm360976466b.79.2026.12.07.04.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:19:02 -0800 (PST)
Message-ID: <3b87f5dd-9b43-441e-bf64-b9bbfff58810@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:59 +0100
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
Subject: Re: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX1mzmyHT/vrm5
 TTrGCTn864BP2moA0zAHSW6O5WyV6myDROvXFiY6e3WEqiKXddqKyrik7cIPkMcym8n+wPmVqoU
 ZnSogOUOX5QbVz9H10w+opHBf6zytJ8=
X-Proofpoint-GUID: JP__pYfLCIIA8clD0eZKg6il3Nd7iyQd
X-Proofpoint-ORIG-GUID: JP__pYfLCIIA8clD0eZKg6il3Nd7iyQd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX9QE5IpvOgM1b
 /RfLjh0SfVus/mCoPhrEwdMaRpFXagE4HpCrWNH263smE9Hu4ucFZ6SNYTrsaWZhxUmOaEmYc5e
 98h9tE0WCGT8tK7G9ZhIq2toZ29UWho0vBCFk+spF6PHf70dbEC+g3jjoDbWbF4+3k6xqg9iJi4
 E1pOY6DAoBks33VU++aoyamglZZXHnjxcNAbUMH0uQvFrUouiQseQ/bJiqxIm8jF45eyWkq0y3o
 w8OlMX2A3us3yoBZk2PFqPmYAk6Acut4+8nS8h1f1Xvp771lT2lbCLbLgmAiOH1Vb8u4s7X5cek
 nu60e0MNrvQQUuMjYsML+JNOXOFjC6AEzkgv1cLPaHa9t4UME1S/5fbmm6kTEwT6b0QxasQtHhe
 Gw5Tt76XiimlDVDmtsRjVqeFfur1c1pVPUlwi9lyMBvlEss06ljttsq2SUmZ4fnb1ZLtwn+OsY3
 5EGZlqkWaNkSCznrKeg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16a438 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=E6zwWeCtYy7uWme69ysA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> If enabling the optional "iface" clock fails after the "core" clock has
> already been enabled, the core clock is left prepared and enabled which
> is wrong.
> 
> Disable the core clock on the iface clock failure path to keep clock
> prepare/enable count in balance.
> 
> Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
