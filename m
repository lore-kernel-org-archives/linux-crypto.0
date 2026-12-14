Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247022;
	b=VAtSNgBMMMR4E+2n+h6VoEtlobeC98aQXapwNEjTK9+AmSxCV6TTiCks38fEkWAmh+m+
	 awBWvUYYQfHterCssK6vAtyBGw3MfTaF/CiR5PMlLbzRXuOdEnRZg6Eil0FoqWaBn7FBJ
	 9LdmXKlgeck42mcrcHUElXyQ4LmEnkULV7/Gi+jFWVetrPRcOLNjvSFkiZnW+mkKLx3yC
	 tlEHqsaATCoK76AY3a2aH4Y5zEGzKxjmzk57UxHVtn/9Tg444i5L4s7b/9coBhxrqC686
	 OWvbfp00F7Q6z6OAdwJe4vbbLLFDabqb00pc4If8tffTLu2coDS3g0rauzyulpe9AnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HvHoXz6+Smafz2mSC6U2d0GbcLp+ZS1TSWzPUakJBZA=;
	b=jQWe4hh22wb74/4R6UzVYDyzHHBIn2zKD8jSY17at7214f5n1vqK0lqi2fXoyUJSXTfJ
	 TcOjk7P7yRaTHJZhrVGIFVYGp42B/NM587ZKYGkdqaJPxzLJenDA+bBZnPVOLt7rvbmH0
	 QL+xToXFoMvE6E2VcRBrII7VYUpSMCVDCAL84k08QJKIVQ8MvNM22+jzn/66oxR3IHs4W
	 0VZgOMcNfvPAuOfEoRNBJ5eGO+uS3fwKUw41qMtLyYGHvxu/mSaxf8icPJyZQ80ncRqll
	 6/0QvH1b1GOarzpcljYBDtAVql8pgzTqlSEmbl/EYTAKZTrX5J+eWh55EJ2XkGVFhNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ur13/lcz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC0A606A6B3;
	Mon, 14 Dec 2026 11:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur13/lcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C0D1F00936;
	Mon, 14 Dec 2026 11:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247022;
	bh=HvHoXz6+Smafz2mSC6U2d0GbcLp+ZS1TSWzPUakJBZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ur13/lczbJeSsAJxEIdWWn+xrsKeyv0leDDRuFch2B0RVR+BVV/VJvVRYzRyKqhph
	 NA/6pftLMC5+M34kdatG4zw5+dZT7kWFCPNOPtiku1UzY/FN3WbjnJpBwszRxu94MZ
	 UdWRdKJ2SZP8aE8+ReAVjE9ZGIQh5kTRmDa6eRzdPpCsKA3PI2CA86oQUOeJucJla3
	 17Hr8AV8kei8+ofExLJ5H/j9aXPw9vugJMb1sIsHHZ6pTzTurNio63Pcq+UJhntAjr
	 id5cYwsw1lDbBC+7y+BQ/ziFNCKB7L1Lgb+44WYiF8ZKTe/SwMFZc/rqxv+eLKFQ2I
	 8A3U5NoD+jvYg==
Message-ID: <sashiko-outbox-268420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-3-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-3-05cf157bf454@inferno0230.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:17:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: unsorted Camano
  fallback entry
--

commit a00ee5f2fd7c160adf66e8f505d9cab608845742
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: document the Camano QMP UFS PHY

This commit adds the qcom,camano-qmp-ufs-phy compatible string to the
qcom,sc8280xp-qmp-ufs-phy binding with qcom,milos-qmp-ufs-phy as its
fallback.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-=
phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.=
yaml
> index 10435a0b52308..25071bf84786e 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
> @@ -41,6 +41,10 @@ properties:
>            - enum:
>                - qcom,kaanapali-qmp-ufs-phy
>            - const: qcom,sm8750-qmp-ufs-phy
> +      - items:
> +          - enum:
> +              - qcom,camano-qmp-ufs-phy
> +          - const: qcom,milos-qmp-ufs-phy

[Severity: Low]
Should this entry be placed between the qcom,hawi-qmp-ufs-phy and
qcom,sa8775p-qmp-ufs-phy fallback blocks?  The existing fallback items
under compatible are sorted alphabetically by their const fallback
compatible, and keeping them sorted avoids unnecessary merge conflicts
across concurrent SoC patches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sm7550-soc=
-id-v1-v2-0-05cf157bf454@inferno0230.in?part=3D3
