Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599290;
	b=EMFdJbd0ta7tPHkxQFPD21h03Tu5oyvs+627frTwpGJbYn+nx77+0/4jxdYwtRWKY7+p
	 CL6oAPe4dGhFyOSmh30kLubNH7guigEfLsKJGXDBdlQvpxdnJcVV+miftvE68t3JQaK+K
	 xHfdgx+2BZyV9OK+M9tqx/w+UHTpyXjAvYTaXfN/Lv8B8OLpImbQBVC7BUAKw5G73AEil
	 Nck5WjCSuDD5xh0svksgXh/gOajDd9TXONWQK/blrhWnV1a3apHv/cgdixh/PT1w0EjX7
	 BN1saUi3DEeWt21/ygVWdVG676TNWP5Dw+OJNqNcaFNE7VrANpRGwgm4QX72zhBgGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599290;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DDp0hOXIkjJHnk2RuyiROooEYvcd/BG6ImiJkdaCeQw=;
	b=Chwsf7Pc559aMAo+bHVB27YAYahygHP82qMaGDdQW5jXbGMnqZx/97DgKHgsqwI3Nb3D
	 +QGUsyMJHm9YouSYxvsc1LueTrrWFuH/3BFYaQASZcATw0J+7JGNItP7oQ7oMPgtlUA2H
	 38z4XSSsqr8anDl0EJmROAfFovxNWIawNjRw0snS0VqEVDCm9VLtuD6DkRyob+LFyuMe/
	 EbGB36jCRmXdCpIwZaOHPzlTNhN62q9aFt9D3x1Yr9DKlS75q/fSgoPbDr5MB29joC1en
	 GsdJA57Euru49jammDum51qDZFoDN+LMwavtQaz4NEVZcBlZtfCBDMPmGE7zr9aShTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVBPYBGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 357DE606A691;
	Fri, 18 Dec 2026 13:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVBPYBGv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B8E481F000DB;
	Fri, 18 Dec 2026 13:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599290;
	bh=DDp0hOXIkjJHnk2RuyiROooEYvcd/BG6ImiJkdaCeQw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nVBPYBGv6gxJVMQna+jkm0FtWEoxLBx09+/f4v0Yos1PoEkcoHGezwb4U1kN3iMkw
	 69GtTA77T7hH+52SnaLhW6QbkMCRJGeEmZk0cLhxiFV3CSVXJrzU4zx2GNfDmpHe5N
	 uY5B6fxt5eE807P8DRAKCpFyWTdFJ+w6bOJhi6WIFQB063+9DSob5fBekRbN3bF/KV
	 /mz3xshSevotKm9XhbpWzuGq0pHnT0VJUd3gv+ah5b9s4RpKznX0MIw3Rjw6z77fpU
	 gbWrpeQj8SR38O3GPHNbaGuNmeGlC6ai7jdy08vO/09UBnp6XHSE/DWYhKz2B4eHpb
	 kc8yU/kG78JJA==
Date: Fri, 18 Dec 2026 14:08:06 +0100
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
	linux-mmc@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 12/23] dt-bindings: soc: qcom,aoss-qmp: document the
 Camano Always-On Subsystem side channel
Message-ID: <krq5327u47czomaoyn5qcfzvx44qke6pntqnbgxodppvxcmvqc@bdab6apgkpuw>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-12-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-12-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:09PM +0000, Aditya Choudhury wrote:
> Document the Always-On Subsystem side channel on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
