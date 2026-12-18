Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584047;
	b=WuCk3IpnRDzzrwVAFhNDKVD7L9kaxDgtwBcQIH9E5FhTe2b1IzvUDkxoKrCgotHqf+jE
	 rfvkeO5eshji3RNOA2gMZ292df5MnlnjUnoaYzrXmtR0mY+8KyztvJ71ffypc8RRNE4i0
	 LpQbBluIek3TxLQ/LgMXllhwaxZ2+hqLuzbrW0F5o6p7/lhRA1CobPuzpah5E6U1Gg3nk
	 pl7FcRc2Ie9/33QzJgeKZc8nU+SepXLadsmWVldelb4mYfdsor225ymcUkKgHvkEGd8wI
	 rZ8Kk/blI863sqxU8SMC1ER/LKhrjjkXUYyYfcRyslB4sVAZgcYFGyhdwpTz0fq2vZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584047;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z+ktUMVJzRFNVm7ZVLpYrtUHdsvj/QWR+gwuuzYh8Xw=;
	b=rXFlCS2y1drIFwyV83MQKp40knmICoJmXpCM7ip9opTTACXILhTaipxwxpa2idIAo48c
	 Cq3LUIe3y8ELg9DU23bEcWUt4HynJXNT01kd9zwd/JIbAX83S9QQGouLIOFiBQobpgpvA
	 pk0V5ckPa5r9UXnWutUzjfP2Rdcg1QaY0Jfpym8cbghTnqPlOQGVMnu2R8ZhxivWrRVua
	 1y75s7dmOgSefFkreDhEvkJYFswVFTpJqKYnauCGaXwyCUoNMfzl3qp4nyMPDh3sdo6YI
	 Qx2pXW+DLeH7d6ih9qsEg9Pqf3tWuKIe/VWBYuwj5fr/GjeNsExNh01egrbcyvhs5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO+SQPxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E249E606A32E;
	Fri, 18 Dec 2026 08:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO+SQPxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1291F000D9;
	Fri, 18 Dec 2026 08:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584046;
	bh=Z+ktUMVJzRFNVm7ZVLpYrtUHdsvj/QWR+gwuuzYh8Xw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZO+SQPxtGku/crrh52QqYOMg9WJnsS8E9+32YD9LNyrUVyWq/hNpCf4+TuM5Q5Lhb
	 VNkdEw3A6hxCp51sh0OnjzAXraqH/xO29xWZH8VUc6S85gi/3X3HU+kIsaaNniTDtC
	 UZidTMVDoJioA/Bt9RoKtcDmqFTMHxzAv0K7rARMKliX8DLJh6vwjtMZxKPYhbYTE4
	 ADY1E+EgmUSnJCzrGEH9PmXGqBbDdjfSCLizoLNfM8PdgOYe+JYL+fLD5PTT2y9paP
	 rV1AhpOkcidi0r/SuZ+WfrGlpeQDNznPKqKxj9EeWALbxX547Zrf/NNf5LvaG9JQkM
	 9av7vwvzPRedw==
Date: Fri, 18 Dec 2026 09:54:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Amit Kucheria <amitk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-phy@lists.infradead.org, Radu Rendec <radu@rendec.net>, 
	linux-usb@vger.kernel.org, linux-crypto@vger.kernel.org, 
	Viresh Kumar <viresh.kumar@linaro.org>, Abel Vesa <abelvesa@kernel.org>, 
	Georgi Djakov <djakov@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Will Deacon <will@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Lukasz Luba <lukasz.luba@arm.com>, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Robert Marko <robimarko@gmail.com>, 
	Frank Li <Frank.Li@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	linux-mmc@vger.kernel.org, Guru Das Srinagesh <linux@gurudas.dev>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, iommu@lists.linux.dev, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Robin Murphy <robin.murphy@arm.com>, dmaengine@vger.kernel.org, 
	Thara Gopinath <thara.gopinath@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, linux-pm@vger.kernel.org, Wesley Cheng <quic_wcheng@quicinc.com>, 
	linux-kernel@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>
Subject: Re: [PATCH v2 09/22] dt-bindings: crypto: qcom,prng: document Camano
Message-ID: <20261218-super-heron-of-relaxation-31c2dd@quoll>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>


On Mon, 14 Dec 2026 11:06:27 +0000, Aditya Choudhury wrote:
> Document Camano SoC compatible for the True Random Number Generator.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




