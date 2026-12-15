Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338127;
	b=JPRCNWHSVAeMRvsMuagU8aXwOklq/VESZx7ViMgVNXHcDT5vbIflIISvzxeV5IazywId
	 u2bRdTPv23x+AG7q5m1KQ8vVn9ulKczBGqhAKHuWn4IbrxKVUxUgoAvOvbH+z2yy7g/zc
	 QNAOrCQ516K1IUwyGv0X39oUrHfpqf5X0X6pGGEHCAmkKOdL+uUXSBzIB/zirhn9qRSgi
	 sHAVTEc2UEN1bZ0MCbi1fO0JDeG2bJYgFobaQgCHTXaKTqCH1rvpjeTHvvyoGzIt0xX3R
	 CNzncooHMQPYgkm9uGQYVO55xvuY3tmLlRWYSqoTqAdhkuov07ypcKYqjVt8/2A3i2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
	b=xonnrnBdpIhLMQVEOIxaYT7AbzNlFJMjakG0aZ95PGoUsJLoTsp5ESdovcBYfFxFwPLE
	 bIV35XHqT/31uKnQ9yeXeIroLRjGdGtm3xvyitdMjZTevsjxxNR+JQMng1yMw2bcL64EN
	 pwjJ1cPmtTMZMr3/aMWz4QQ6DxZe9xz6Rgjf/W84xCg5eRPS8OkHgr/3EuH4yzCqpXjgI
	 xYRFxkNUsy0sWFFUveBNykHFq+8ap6fSqDTqQKtE6uVlZEMnuKSFSWbeEKufOs3DcqEd5
	 g7g9JOcSKvaFA1/Dx0mW9Ym6s5Fc3R+5aCAfs9Cvj1bBxslRXQYfZk0iEoINQ/thtTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A7D606A321
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A7D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8sG9Z4126544
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:35:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2tsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92135a58c91so17504406d6.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=KyY14D1FH3NCcudne7YO06aoQrpOhBOUnurFKC5989erMglGGP9gCGa4dJVe4Do5q5
         ZbnPu/jdbXVzgC1taqLNOsXhcKbLkv1AbavZQlqbjTOu7DUwiYIi3/rupEqHja5ob/yP
         vDgN7grz9ZNWK2kWsX33yE9jX3O9Kjuoqi/TGKj+lKhFP9oO1hU3p0vWWewfxCS7gBN5
         fWMRMtxgKeBFMLprPLyZibNNIPrHwvn/HRAA5X3131pbJTnicHjsA9dT7jGa2jxg4M/g
         sEl8vSEkb2l3NP2c8MWHhOfi+g2DF+EUfYpGnCokjgfBxj5pOFXyoQ8P8IjODMzxY6DM
         lbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=swrj3KyES73Fs3MdLx64K9y8/cYUmZeESKKA5TVgMijL0E5bKGLADsW1jgAXjOIA57
         yWXj67jO81TadLWETvuiErbONIRO1vECaFKB3BOKgT20qLZUDHvFzTX4MG+yp/8s/7s/
         C9O5PAlRh0CMCRAFcJOWaZd4BLVCxxqaLlSwMFMkIjHj12EDOik9Tip902okO3rgPJo7
         54QYXWQRbJR39cbyQ+iaxmYHIdRHJh8d91ADo52MXlw68hS5RJyJyOnwNeb0g5j9nJyj
         RFwOIhs9brYs0V17h67jPssxSGFRvvghJv1dt5PfOcqdQGSgXtepTAbPj7KKviyKAtD4
         9u6w==
X-Forwarded-Encrypted: i=1; AL+hErG//cuBIQ8+TdbkuJePMVYqGA2jf1XNuEebdSaFhA47Si4tFmCPEz4IA7VsAZHgQ6iuzEiRT/BeIOfESNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNCVqfcbxzTmxcuGF9DFaIChK6HZF70/QYJsVtj3Pjmz/TGXz+
	S6fB8R3309POWHXSZYaC+JBTb9PUJyW4bLkWTus+QZKYQyy1RAZS6eAdhqyKVcS8R+P+KDyhwOb
	LAwLAKbpamIn5t7jYfUW09qLtWmmGxvd6CX/l4ufb3Ki4fr6dHGzPKRF5llLm1qtVCjA=
X-Gm-Gg: AZFdTZehcVxLlzSlA1u1Gm5+S0+7XlHUDPApIn16oxkcvPmL283tfs6e9npNTe96mRI
	3KaBZf31L6DgtMsvf32OM+mKaAQ9FM1mFWKslVFO9ErPVfUdTK9YKONhy1htM9gqztLfoHxzw0a
	bXNHrexUX8QsfL/oAlnfVFKqIZhn25SDTFBZY52RGb8wJyBc8gWuMLJocInOvOa1VmUNR9E/XsH
	fcZ6dBDJXxrt14Ik0Efvo8puCIZWC5OndUpWhfu0l9sJ0tUJZ4JtChfDOUWhBdhLcXNTW+aJXlz
	0DEyqA4noxc5pbHJoOAIl/GukeYOXGyRGuUZPKkUOvO0UEAQ7/mHUKnZMIjF321XyQetfgz+EVG
	SP0QuSkhqJXC5rAtxk9MGGATJY+vyQXdW4p7ZeBXTsF4PNmFVrUYQDoZFzbJVIRmNpxqAwE84eg
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484281cf.70.1797338124844;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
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
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: UEqwttgrX6WJqsvXPA-L3cY_93dxWLdI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX7f8yTorHk0cy
 u18attymAqiV1YW+/KEJeMQRkmuCs78TK5b/FreQsoxZsIrNERlFIwYWWglnCoNZeX8JWFFt+/z
 IjBu0iCRp1ZTDhNmlD2nWbdnYmY9Xo5Dm+sDqZdXj7eVLcE/dYdvtxAQgSRoCF65sHGETITl7su
 HssdVTNm/7xAUqD9XDvA2MT9sBnMhldV3svl6w0ONjNnI7RDePoR6yruyz1ciUg7AZa7LPKljHr
 wpiXlNbuAcgYvRljwwQrcZqWa9oGwBd/N2N4HBQt9MxtAQXkgx5KQGif7BhaopYxEAjc93ik4jf
 p68sYjDBhbnKLbXltFhVNAXkEAP0I77Ubj/HorSzyWCR49Mw0OCOL/pXjgbUck58G16SrGcI5jx
 1DApnXvFe9FuCG3XiQ/OdGL6xwFyfN4QUnKaqJp+nNlk40NRJaLKP9uUU9g62RN+azlfLXmG/Yl
 vipuFbhA/nlk5yhjsKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0HXaf6Sc2U1W
 D2JHa5KyfrQEVWE7YZShtibUwPORP9zunuuHl/NAC1wFwcf+bnQFUU7ge5f1JNe7hr/TfKYVfoY
 Saw/uyjzJBTYiIyqv3uUoscYU+GINGg=
X-Proofpoint-ORIG-GUID: UEqwttgrX6WJqsvXPA-L3cY_93dxWLdI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
