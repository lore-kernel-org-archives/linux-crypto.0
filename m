Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=k7XTVEm5XaZhjUfeJGfWQLFRz2Dd1PmGaOrXRkbewyadyOZTiglZlOVTkiXgb20nKiej
	 f4sYfkrs/yEcSEBdh4VWSSshTKJV0Z3JEs3FrKygltRLwV5kkk5ro0F/ob4IB2UHokxbI
	 l1vaBS3czHeiYGprFHyZfTlXmH2PNtPFZj/NN82cCOl5GbDcmQdOscfH5vkdNyi4JRSc7
	 2MDRXqiC6KamuDa3OFCb9FyRSj993YIGRKX0uKqB4ygUUjfc9ztIxK7DEIwAgNpm2JQav
	 BiaaRT1n1tKhJJl2sNGrw3x9899t3Bki+0wYUNCOIjj6fK2nft5+YzoXwxp0502Dduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZTPCHp+ApuN+QAHrkAN8KNUmj2NyqZAhIKPwnH5cdTY=;
	b=PfvXkYYec0am7YA6kKSutlpNCYkYmfTeyZl/xqZSX4P5qc2nU8NUJqDBy8HK+F15E5Jn
	 j0vzSXB2ojZA3c+raG3nQeU0McGaJb4/RmKPzC108PbuYMYYrhvxUDI5H4FTBsC/6escF
	 bxlwjTwjb2kCnzYOxNjK4G2DVHU92tQjEXPO6Nr47BJpdbe3+C68FhqnGQVc3lFGRd6u+
	 Oyn/KK2Dsaz+pAh5RNiVnBDAA3d/dIP29sDn4K3HC8FLatXGWb8FIpGzFjkGdzXQa8duc
	 AcjmPuoo42HyOFl+oDcWurPop7gxWayEeKGkFPEQ/cK1xevov0gLLxIvrbye0c6fH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZWhu3/ro";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637ED606A31A;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWhu3/ro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B091F000E4;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=ZTPCHp+ApuN+QAHrkAN8KNUmj2NyqZAhIKPwnH5cdTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZWhu3/rohBbKJBi7mJttsYvu/XjTrphyI5xGU1OU4rFyDEZ3ZgBc8OgSIHugjUURl
	 bmDn5N7/PpY2CcQlaPBdnu72yKgbZQf+a4IND4e3+aUn+IEYN6bFsKa23PTvugRQEP
	 1vYPex723FzeS2f3E+J57MC2BuLBhQ7BlM3r5Zqe6ufQy/3Ev6m3+SVmQE2vPc++RU
	 PbwS9kvyVus16eq6mEhWR0/IuHOEX4ipAmHH+LTVDLJA9MTo6TmD6J0A8gEgYzyl8k
	 qCczWko7sezQJfuauxOkjc5vx+fG0Y3b6XvxwMkI1SwGFRKPjOVRfeEdBJK2qj30Em
	 DUs8joxbonWcQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	linux-arm-kernel@lists.infradead.org, Robert Marko <robimarko@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	linux-usb@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-crypto@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Robin Murphy <robin.murphy@arm.com>, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev, Guru Das Srinagesh <linux@gurudas.dev>, 
	Amit Kucheria <amitk@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Will Deacon <will@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-pm@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v4 13/21] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
Message-ID: <20261222-cute-lyrical-baboon-e74bb9@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-13-69333fbc3230@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-13-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:13 +0000, Aditya Choudhury wrote:
> Document the DWC3 USB controller found on the Qualcomm Camano SoC.
> 
> Camano has a single, SuperSpeed capable controller with five
> interrupts: dwc_usb3, pwr_event, dp_hs_phy_irq, dm_hs_phy_irq and
> ss_phy_irq, without hs_phy_irq. No existing interrupt constraint
> matches it exactly, so add a new one.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../devicetree/bindings/usb/qcom,snps-dwc3.yaml     | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




