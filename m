Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=MR3t7ln8HkbSf03J/fk4odo9gh/4pVt7W+87zZri7LdQNvGgMqd9PmtiEOvVR8ovXKmh
	 Z7nnZSqzy83lrnC9v0UN/A//uQ5qeYZHS86usJzt9Kp9d7Tpi8FF6vML3pYD5ACahte2k
	 SOpyqMLDR5eULMGllnq6CI/2Ri7CJb+KgiUTKl7q8oDii7xoqorjHuTDPTez4w+/7E/tg
	 csWKxWTSGgPn5Or3mnZwAV7JyXI7F14EAbsbvmclL+phJbj2z//+EICUm8kBgNRnRMih0
	 ziB9jPLyxrAcQ8AQmZmKY4qY0iClRbDlZ6cq8J/IfGE7W9Xa73/WqKvuYb2R8kXr0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G/IdtDC77vC74W1jmQHXIPo+Vx2gk/R6i18BmHRCKaU=;
	b=V3XnDWet6zQTj32nweBEC2ZXNbbpKXZjuXnopzj1QnfKo28e0x7UhWGyh4OPWK051m+H
	 GpWe1qTzNuK431P8Zy9di4pRyB6SS0NudJTRQsY7KqJP1QaclPR+4xoKdPYGYCdA7QP1E
	 RRhR9jwcFDFlBICXt4sUshMzRz1ZonHlcd99laUIzu5XgKQDz18BbsKHc6cytyqhZAYVb
	 wekBuF0SggMJeVrs2ehEFlVPS4AI6kseTps55D5O/YcNrlMqqL6CIiYX1iS2I3/RcQHOB
	 JojSVNyXpVK3DshTg5HJBov6or0t4R0E2rv0YDJTxswepJUv90i5/eIG1JWDN2CoDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnePULCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9ACE606A681;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnePULCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60AE21F000DA;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=G/IdtDC77vC74W1jmQHXIPo+Vx2gk/R6i18BmHRCKaU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LnePULCE3NkHEaj2qAMXZaesH8KzEbsbmP+BSU0KngyvSZFO1yqe+VLKtw3x+oNp1
	 neL8296MZ2wE4tZknYTm1MH1ZEDyo1N0oc6qpBjVD71k84DgoHlwmoDHZ2pIddRba/
	 643N1miwrizKl5C6lmbEVx8eHeeXf5o6Dd7j2wEnVPx8GrlAW+WP9xRxdpuAXfM9cS
	 jG/80Sewe208m7PnXuSt2QRfeJkla9fho3HQoKg9ucYJZSjN7TMCfIWM583HZ6hA2P
	 M4lVJpmmmQIVA/Hn8fu9HSmDS8oNVc0925QtGokKM4CdMo/uigVtKyQUODyXFyLm+Q
	 MIi5MwIZ8P5BQ==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-crypto@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Will Deacon <will@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Frank Li <Frank.Li@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Rob Herring <robh@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-arm-kernel@lists.infradead.org, 
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-phy@lists.infradead.org, Amit Kucheria <amitk@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	dmaengine@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Abel Vesa <abelvesa@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	linux-mmc@vger.kernel.org, Wesley Cheng <quic_wcheng@quicinc.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH v4 07/21] dt-bindings: nvmem: qfprom: Add Camano
 compatible
Message-ID: <20261222-inscrutable-majestic-cockatrice-81d6c3@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-7-69333fbc3230@inferno0230.in>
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-7-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:07 +0000, Aditya Choudhury wrote:
> Document compatible string for the QFPROM on Camano platform.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




