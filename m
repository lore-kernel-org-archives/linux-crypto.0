Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583522;
	b=5FRCJJ8pMKzbaJPO9+BCoWNdeylbUzF+YwbEfHJH7qqNvyqJzDDyjUXGmRdZ3Cr9BV+R
	 0f3Ewqk+8tdR4YUbAm5dToS3Bp13kWC5QdXgBOcTjFrSwnvBmfDiVnxmDrlsxc47wjuXW
	 oNVwD1BQWbk99RJbPJ12+Is433xgGZDdTDaq+mw5DIgK6yOnia/EQOYvV6/s8jGHLZA/i
	 mP8JDdFxmuC4RPj8Wadt08qV0bdXZ3UjZEzOetZwfyImAZONkzd0tLNA5f8CQRkaGHrji
	 6ji0srNm53IbZx1F/AMiK2nHK1oZuEYfyX5UjV4jlEYtdY2wyB3GIlavSFDYaIlLXRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583522;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P/8m1er6VNbR9Ne3Gwl4f6HNYVUDzx9AegncSMQpKJw=;
	b=JwnhvRj7op8OFGBJ8EanT97hi+nmtap2UWqhZK4gOUkXPsPiDAFj5Q6NVbxvtkMBKfqy
	 THzhNIF6ukUXIlXKADw0k+67SKecl2oFYZRbr8wnMabSSHOQvJP5Qo0KsKOTn4K7yAYu2
	 xbxjiNua1eOjDnGUWXBiIDcREz8sFehLonxniceE6KKToyKN/Jwsyr4/18GXW5OwD/nlW
	 MKPoJhg46RioiQRkGkD0W/5imfAPF6DDrlGSO8y3Hqtm4/vdWTgLfuIG1icxcsE7ZDcNy
	 aaOpelnJzZbo/7lVsN4dPpZoNPqZP5skHI60dEKjroYSiLkubWz4nfHd/T3FHpPWFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFhtu0UJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D15606A336;
	Fri, 18 Dec 2026 08:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFhtu0UJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEB201F000D9;
	Fri, 18 Dec 2026 08:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583522;
	bh=P/8m1er6VNbR9Ne3Gwl4f6HNYVUDzx9AegncSMQpKJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZFhtu0UJKcOHPmtbUTQEIWpzlkoS5Jc7VXWORsjNh+4T0BcFBUNBADvOr4AlIiaSS
	 jPWS2vS12RAAOWX/As/KaPH4WW3RYLVLqBPqXhp7GhE8U7JDPE/kDI7QzQw9y660MQ
	 981zPU+fOdO2Ac6/SP55F/I+EOYSpZy16wxV/4i8zf7MWED58JHEa0Dn7AC+vAR/za
	 4dKi/7s045vV8mSqsf3TiHznw9W6oN+Gp8JMiDHlZapgWl7da58AkfnD20wYeKclQD
	 r64tQBbsDlN4CbXo2EDCaF5PELf2A0CX+AtMNuisrruX3AGehAf7J12CpBEwqO0iRJ
	 zcUtDv+D8zmNA==
Date: Fri, 18 Dec 2026 09:45:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, iommu@lists.linux.dev, Lukasz Luba <lukasz.luba@arm.com>, 
	Robert Marko <robimarko@gmail.com>, Georgi Djakov <djakov@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	linux-pm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, linux-usb@vger.kernel.org, Jassi Brar <jassisinghbrar@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Manivannan Sadhasivam <mani@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, linux-mmc@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Abel Vesa <abelvesa@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Amit Kucheria <amitk@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-phy@lists.infradead.org, 
	Srinivas Kandagatla <srini@kernel.org>, devicetree@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Will Deacon <will@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Herbert Xu <herbert@gondor.apana.org.au>, 
	linux-arm-msm@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>
Subject: Re: [PATCH v2 15/22] dt-bindings: crypto: qcom,inline-crypto-engine:
 document the Camano ICE
Message-ID: <20261218-loutish-sage-ferret-4eff1c@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-15-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-15-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:33 +0000, Aditya Choudhury wrote:
> Document the Inline Crypto Engine (ICE) on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




