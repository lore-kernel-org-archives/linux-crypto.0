Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599328;
	b=AJ09ow84wu+dyD/WYbN8wHf0Z3BSeOSmNoUpwxhv0ATGh08lZvNM88gmMtfk9VQ/kbfo
	 iQ7+3a45bfFDrhf9M06QhNYHz+QOdnoRKw7aHhZ+w8PJSwOTK2ZfN41dGTlTC0fjLmxdZ
	 HNGIor/KlMgm8dU8VN01FkIUBZI05vtDu/7crLsQAqrn2I8VDiMC8CR9AZVBmheR6Idm0
	 zsD/YrUX61OeUgudZ5oIv+kwzxDSuW4XRVQpFq9M59SWngDN3ES6v0cMQgOJ9WFE/C1lf
	 85NDrUV3aTs8sP8UXnedl2K+MwhHfJi2Fr9ODdvbQqPz8aob19mXItSBzobvJcjc9+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599328;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5btSy6rwQcepqSKWQCKaoZgbbgWdSyrOOQIX5AElZUY=;
	b=0Yivv+nqGYcQHXwumSwIeCWC/2fDH8jxP/kz5qmEG/8UMLNTbaz38MsCjM4gWOGRUz6Q
	 D1NgZ2NDZnETPfT0Aze4rnJm67/Ku4PAEh+IPM/bIa/fp+EO7q1e9Cn/4Hp+RGx1jdvKK
	 b23xxOwJIEZQMCi481Hf9OQ0IDMnUdsYqFAKMCjyrXCKAXBho62e/IZxo7GAWp3oG2cjW
	 z7bq4ZSHwvVNvNGiLayPulKqeNEBkfsKfauasCN7wYacj45pzO7mky1aSNBLA9LPJzbEz
	 SFmUqtSwuzljM/tN9de8aFXzU8bj+csMRq7GhPrpLHAxD2fD5alQKfruQUWsxILwwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmXVEkND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A054F606A68E;
	Fri, 18 Dec 2026 13:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmXVEkND
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 437861F008B0;
	Fri, 18 Dec 2026 13:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599328;
	bh=5btSy6rwQcepqSKWQCKaoZgbbgWdSyrOOQIX5AElZUY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EmXVEkNDwxlQkKgQ0y5OSP+OWeaV0tPfD8/Z3iNPn7y68QJ6Hxk/knKSSI5q3bvob
	 ZKHwzKLo28kxBkhGpcnE3RBR8CJDHca7336fKkJL3mRmPuHrfFopMus/ClMRfSbdgB
	 x+JBFC2vAolSlOAGZ8gEyb5kN1mrk8eL/Kq0RL0PHE+YxaUNyuSMoWMKIKKzmzjOIt
	 65toGVJ1YtqS7CieSP07f2l6zjdOtD24PAVtg6layTNAQ5jER5zM/gGAzFS+B/wFvx
	 g3K+aZFDY1Y9ygswTRIdKMnaoCNA6cM5/Di8fRIWjtxQt7wHVyoMlWODpvFm/T+jPP
	 VEwKQaghH/lvw==
Date: Fri, 18 Dec 2026 14:08:44 +0100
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
Subject: Re: [PATCH v3 16/23] dt-bindings: crypto: qcom,inline-crypto-engine:
 document the Camano ICE
Message-ID: <fs6seth5yndrmpmdlql6w3jdbuxjclxghno6eyb6pxonruhypd@ilbyo6wyfcbo>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-16-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-16-33971f121835@inferno0230.in>

On Fri, Dec 18, 2026 at 12:25:13PM +0000, Aditya Choudhury wrote:
> Document the Inline Crypto Engine (ICE) on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> 
