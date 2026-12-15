Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341240;
	b=Co6PbnMF+MGdLHqQwaN9agIaS55gp6ebDc3lW0Eljsx0baQAVAanxpHRnGlLBqDoeYq3
	 2v0Y+Z+FA5cuqKcpRqQ6knLP/77hOrWYKPojPwkydUzsh2/gJ7g1v8NffCAbvTklzxwyY
	 I2GaQI0cd+s1mDspIrbettcKGrO2/oDBSZuoevN5idz9R+2sLCapFMc1esFcggK44H+mu
	 5r5lrqXvBLK/SL1o5owVyPlPxucqjnSaa/J/CiEOQzu4KZzyiBPf+MEyCkRBO240WsiBe
	 wDHW93OKEwF7FfBZ0RrNmh5BvhKA2dtOEhI1zillclBGmb/sp/8r0N/qW+ajTbPRxFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8Oj1u5iY47Z7itusqfWIseZyn7c/OXCDNdje6ZNHKfo=;
	b=xnjB3exNNAKwq4h6z5H+4hNBpWPYP4qtfe8fAJgDWABxTHUE/jv5j5B9q5zksPjEm5y7
	 EpsGt7riI+l7dnWm4uCU0vkw8WFUWGwtqM7ykmF+rWQRKuqpYD72dfzqf+ixKDjXA9F3b
	 iJvUL6VYhPc0FHPko+jmwCS40HUXX7Phq17w0kAHPVshWAIbpodwnBrZ7HuYUYXlmuOji
	 co36Ld+y8hClfS9oTSmxyCTKk9AUvrSHytuJEiVN69vYQo+HRoJp/hs60O2VBUZmrA6fW
	 pA1lGiSFJlLa1qwMduHmK+oRC0IaasNJxo2uUgDonLfM3qXKx7j941rirvbREhqrykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btCZsjbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 81E73606A336;
	Tue, 15 Dec 2026 13:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btCZsjbO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 681DA1F00936;
	Tue, 15 Dec 2026 13:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341240;
	bh=8Oj1u5iY47Z7itusqfWIseZyn7c/OXCDNdje6ZNHKfo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=btCZsjbORlgR8WA0an9XAF4HHf3J8+NSCE/ueZHGuQaDNbPHI/IVsZYNDeiuFazZ3
	 eUiYP8q5/nzJhsEnrcLqO1CBwdyBGfSUeFN8WTnH+JSoWwguqT7HNX1QOBzjiqv5Om
	 BnagyxRThFctEXHHUrP85XOWZROxgz9leFOtMkFmmLfcfxsCtB2Nh67+1TCEIB3z0F
	 u66a9KbdV0nVqba1tptkIc9zX+/HgQfLsa+HWTzcGE32vNEDqqLaFNS5L3zgUVk+Lj
	 Qxv9gLzQGNJWoGFIEkxkVGo0O1j/QqRkh+dkVRqF4SekJ3asZnMYeKEWy2HP9MFSgo
	 UCcOkJDEms/vg==
Date: Tue, 15 Dec 2026 14:27:17 +0100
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
Subject: Re: [PATCH v2 16/22] dt-bindings: dma: qcom,gpi: document the Camano
 GPI DMA Engine
Message-ID: <pmgksrmwy547oaebbrihhqjsdu7g46qh4jxu3bcognmzbnq5rj@vnrn3x7lokrd>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-16-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-16-05cf157bf454@inferno0230.in>

On Mon, Dec 14, 2026 at 11:06:34AM +0000, Aditya Choudhury wrote:
> Document the GPI DMA Engine on the Camano SoC.
> 
> It is fully compatible with the GPI DMA engine found on SM6350,
> thus using qcom,sm6350-gpi-dma as fallback compatible.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
