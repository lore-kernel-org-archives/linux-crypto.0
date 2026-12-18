Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599166;
	b=VELVvNKpOnwnwzgCdqFxDKgKAJDUBUCP1l4LOaWUhPF4f/nj2cWk0ujBidrohBHx0RR4
	 fKKrTvHje2StySFmeK5jxLqLc08EYnugYfGGNVrbTJjvElHn4xSr8rwUDWbw+alyyB2Vt
	 KMYQn85pV2CyJBBx+DNXruJgU0MiUwtjKYuhRHZCYusb01VUrr14SuxaFUWw5UYAm92hk
	 CRCNjsl4n5X9LZYdeHFr0d2id3ufo8k771z/RPmUy1FYKbkh9RDFMKPwVVqoSyfdgZXVs
	 X8n7tnWmMdrbAIPRKEfBFKDuupHqf3JF6KRJrB2So6SCwtq8vQFUI3WJSpmf89l8MKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TMBBw6EDWLIkCkAdNIBV2bLkiVAySOCD7KEf56PfwXc=;
	b=uw03aqRpiFp/4BnMaSiwYl4H/VYc/lVxJpuDr8CDXilGRHBU51mibmXnsWdmfB5ZWw/L
	 fgxRYfbTbdE7gvPhf38CSM3NCmhbXw/UHGTDRqvICiB6a5KsKYuJ2xS1PReer7lv/mH3P
	 T8TLZjJURsJPu7+YA53+HwCyApPU1nNfmA5gVOpg/UVYUOI3X5Ntrkrdc4mu5CJCaZExV
	 JxL/mhe/xamRGRTKTyqR2plg+bINdP4nFsiLhOnZwcCCoFpPZIm+x2et2sJvQapZr96cC
	 Enwezaqs4Sf1Ofi2ySnX0MfRLDxKyH5I1ezJBzqsneEkNiJfaq+sUso5aY0x32q0Tew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bslp5nQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 55689606A334;
	Fri, 18 Dec 2026 13:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bslp5nQY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1EADE1F000D9;
	Fri, 18 Dec 2026 13:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599166;
	bh=TMBBw6EDWLIkCkAdNIBV2bLkiVAySOCD7KEf56PfwXc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bslp5nQYsKFN6cew6l5aOx/FhfpVpWO5+Jwr0gl+smvJ1zN83HqI/WMjJu779ccpz
	 z94VGehcvcM8WDweks8JjI3S4nhXasIswRKcmJY6YLS4sQyPpRSTovc9kT7k61QHsF
	 OKnNv5m3C75IE8xUq9aknHsva35b7QRVz/3ewCHo9VI7+nz5D5fSb4Rcl9JzRzGWur
	 +pEq09wENAF8jEFfKgYeVLrpQP2udE+StQf3uLlbPvCwjTQfPtlhDKKLB06Mt1OSU8
	 WWb13zDet82DMfTpbqC1Kws1YN57psiToezUlGji60tP5duJM01N3g0qpd7qiCsa0D
	 sFfommqTy3c4A==
Date: Fri, 18 Dec 2026 14:06:02 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Frank Li <Frank.Li@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v3 04/23] dt-bindings: phy: qcom,snps-eusb2-phy: Document
 the Camano eUSB2 PHY
Message-ID: <g5rm4gkpuheg7fghawzp5qotlggp3yuuxxxfwpmcoewdh5shyu@ic3bzsrwi6pt>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:01PM +0000, Aditya Choudhury wrote:
> Document the Synopsys eUSB2 PHY on the Camano SoC. It is fully
> compatible with the one on SM8550: it takes the same clock, supplies and
> reset, so use the SM8550 compatible as fallback, as Milos and Eliza do.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
