Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=bD1v9bk1Prsu4NMZoVK71p4G3d4zR8+lOr8ZEyWRgbmU6lcj1IuDhzhTXqxIwGoVKFa9
	 GROaWfgYE4pOgAVhB+0xoz1pLsYJ8edBkNkbywKPM8zkAc843adE1iirsCCIrVT2+FXGp
	 3YlABcNlijG5uMXSipRPLZuzeKcUk0M2/5kykFcthR1a1JOn6CDU1BmM8KIPoyhCINi1y
	 KfT3iPRRKOvy+8olIcry3UO3ldH/j58CNQK9d5Yx4DnwFhyp9HrliShPrXO76gzPQ+pmC
	 0X18LPxYPBdxRVW+8veG8TPCjhTQEft+oovQLE0ULesdp788S5z8Po3quIDQhwy5aZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rrP0hIZ7jRc60BXpbmACnPtYtAzDi54FrNAvXI9OGI4=;
	b=JLSANypJENPwEC5v4eFQwhJAYiKQ7aWOhTClFvYubej8sqzMRUmvdE1h5IwMpPbRKANa
	 ZlvZmv+B6LAPgf3+Ae83j+Tbwy1gwEhSfj7X0NAEcIbQaM6O1NMpvnTxGXBb6ZnHzkLcu
	 t4m9ggZZ+3KLxbj8+UlNl/111Db+bFN7ISX64PkCvugutd6uloJss14Ss3fndp7MJR9Yl
	 /rqpjenZs2msUYsjePtBtivr/Qb60TrdX0v4umOGaj71XA1+w14sbx6UIoXfw/fGQ9g6q
	 tylyvza4OVQXPKGo951/Kp+JiitSeWPFe/g9N/V7cfZtcizI7TBdoW7jaINwYT3Om+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIqK64Wi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B4C606A682;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIqK64Wi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C76E1F000E7;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=rrP0hIZ7jRc60BXpbmACnPtYtAzDi54FrNAvXI9OGI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dIqK64WiAaHFwLj+KyxFeFEkdIsjDuj6cJfh4ZkaDyZI2JgV8K/QAoKAs4Eacatph
	 nrtmpB/WtAYa2ptV/XD4loiU2IGtsAOEBTTbyvf09Fe72Hz6v+rnPpdki6J8RopxRo
	 uTazUdnuTvv//utx3/Y+0we1QntDBXSvymkMGGaYM+Zc6phHIKaoG5Gmphk4xzwMHX
	 e3O7JPjE7/0vmFLj1EnSXKO5YS/VuLkxXB0bugbwsDuSz5alsFgKQQay3+u8hITg7c
	 DtDKLKY8B8hlslerlVC6r8ZxGNxoAypuR9+nWARHGvPw/oORRLi0cSFvno48R9HBj2
	 peGTYnuPj2BSQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Will Deacon <will@kernel.org>, Frank Li <Frank.Li@kernel.org>, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-mmc@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Thara Gopinath <thara.gopinath@gmail.com>, 
	Amit Kucheria <amitk@kernel.org>, Radu Rendec <radu@rendec.net>, Ulf Hansson <ulfh@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, dmaengine@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	linux-crypto@vger.kernel.org, Robert Marko <robimarko@gmail.com>, iommu@lists.linux.dev, 
	Jassi Brar <jassisinghbrar@gmail.com>, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-usb@vger.kernel.org, Georgi Djakov <djakov@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Konrad Dybcio <konradybcio@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, linux-phy@lists.infradead.org, 
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 10/21] dt-bindings: firmware: qcom,scm: document
 Camano SCM Firmware Interface
Message-ID: <20261222-poetic-delightful-hippogriff-ddcbab@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-10-69333fbc3230@inferno0230.in>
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-10-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:10 +0000, Aditya Choudhury wrote:
> Document the SCM Firmware Interface on the Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




