Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949182;
	b=bYALyYMM+x7ZGsZ2ST0vjYUHHWxKmVwi08u7Gp4Yu40ig3OH2K0Oq4IBLjRe1BIJi+WA
	 5aZot0Gi/TsEeUhm5LHUw51vTEn4e/LvEHb1r+IrHCUpOSlcCp5HYjgNOMIkdEkg/X5N9
	 4uOjMueMquxF1r7DRY61UTSO9Uhn+bz2Xb4TJEjRkhJWqGbrmpkDP1nucG1JdoACQZOIa
	 sbycpvsWJwsVZYsqhGnnX6nTHO/mDBX5o6byg9nimJVaoMymyUhglmSCGzyQ7XAdhiWV+
	 SlzmBzufIvbztuANTzE862XICM4M4Q5saWrTyxirmbs/cbxIrJKq3ZGLSRl3yHAeMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=foX4KZH0BKf14O3Tu93w711eK4ulRL6vU6WdLzGbweU=;
	b=jwurRIdLlUQ1PoaXDYI7UC1lPQNt1H/J+cVzEcISH7QMGrl0iwv/uCTKJ0WzdTTWYuse
	 pbxlnDzDzS3Sm4rpNU+02o/CAf1qatqtqux+QtnTHT5MA0lOr4HcRKMEJgadfkAZ8KZyd
	 i9+6kX1dlC/2f8NorweuRG1FDyX8BlO2gpxZMBDCWEWmibx9V3oPgCAUPRGTfqeC0np4m
	 kxCtbAU9XYBjqUJvch9N/eZooKj8KMLhYuXGqnQg4VQq4J82tQaNsR32aaF1nXJQ3cgTp
	 ZHm379mqc433n4E4gVZtCv3rmAq7NwnM9GUurUvQMRnQgQhV3/ZvJkHcexo3uKeHYkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQSFOZTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BAD606A31C;
	Sun, 29 Nov 2026 10:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQSFOZTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE02C1F000C1;
	Sun, 29 Nov 2026 10:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949181;
	bh=foX4KZH0BKf14O3Tu93w711eK4ulRL6vU6WdLzGbweU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kQSFOZTFmSCels4UKODR7l+5gTK84I0eYk5ZeXcyteFYuPOmPh9gS4hBkYwl0+YdJ
	 zEpRdUN1YEoB6+jo++nB33y3asF1QEUNh/sBkhBGiAh6iaPt2jYAlHMuL+amwGjo3L
	 t8ISHbUJkM4WDYt0vpVix4u6EQtdvZeZN/ZDzJiBLBpZEt0BoZOAJ+5AUQj3ytbP37
	 JavVd/dAT7UZ9B4q8fM+MuYS1ileFfRLkeeKalwTNka0wpSzbpbTLxLy4/U/YA4tFP
	 N7OPtgSe9ksnYQdK5KtGuAbb647PvEroPQVKNtrDRtulM8f/NSiJ1W2UBMdyNOGpn9
	 TydcHm0godWUg==
Date: Sun, 29 Nov 2026 11:46:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: Re: [PATCH v14 01/30] dt-bindings: crypto: amlogic,gxl-crypto:
 correct clk and interrupt lines
Message-ID: <20261129-adventurous-wine-binturong-47dda6@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-2-jnieto.alaber@gmail.com>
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
In-Reply-To: <20261127120103.1532882-2-jnieto.alaber@gmail.com>

On Fri, Nov 27, 2026 at 01:00:34PM +0100, Jose Nieto wrote:
> From: Alexey Romanov <romanov.alexey2000@gmail.com>
> 
> GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
> Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
> engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
> field from schema: name "blkmv" is invalid and "clk81" is confusing
> and sounds like something global.
> 
> Also, GXL crypto IP isn't connected to the second interrupt line.
> This binding is useless, there are no users of this line.
> We must remove it from dt-bindings.
> 
> Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
> Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


Incomplete DCO.

Best regards,
Krzysztof

