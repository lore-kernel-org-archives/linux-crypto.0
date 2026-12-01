Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124681;
	b=PU6gEsqZoD4+fi2UlT5t60Ns4z1DvjX8xhQezY/ImrWvlgi49J6GfnnjGLU89gdv6UJB
	 0Xw4SFScqfpbfJ2kV+dIT2nQ0IBxaw+OzlUM2UGTDOZocR4R6jb0jUaVKYJUvUJqL2tIp
	 Hx79FL8uZ3PZwL8EAn64qTyASMhWV2MxtHF9tIWMXfJR3PDAKsiZc6UNqg8zPzG+GwxYS
	 jcql+GHYafZho0eLDRXs/tgmPi6sOb1n+rvjPaPfFOp4kUA4K+X0ncSOiElv3/nbPbZAE
	 Eo7Gi6gj3cDa35FHPrXRc0zUGz6lQBoU1rh0pxZOCHQ3mtKTKemQt7BtUVB1PKcinTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124681;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HEVmQXWMuiV/CjpgKurIaPQWmc9RH2VvuKi0rrUJCnY=;
	b=kp7I7LvLtzqhtGDK75f2CKKdfcgYY7CuGRWpG5BtPklU8a/UpG5djDNvA1sPY4a1fb6x
	 40SJjxPBeGNTFT/UG5nQ+zVGR6M/QfMt4R7yOF28UdjyskUMwZmi7mJZ42wVfzDTqnase
	 gCOGUFpeW5bb15zt2BLNosJEgrvEU+Pvi6OIYanahdjAHJol9eM9z6d4fw0aTAO3L3KIS
	 xO5iziT3RJzXKidxmIvXE7eR46Il0yfKTg1zooSkeMy7VxPKPVeucwPV46N1YtTBXG8fL
	 oPKMYpO4ZnzKm/wv8bs924IhNfZTrPO+FhkL3xfapsT/h4JtAc2C7tbQwFQADITBBYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AseYRWay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D1606A320;
	Tue,  1 Dec 2026 11:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AseYRWay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9CE1F00897;
	Tue,  1 Dec 2026 11:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124681;
	bh=HEVmQXWMuiV/CjpgKurIaPQWmc9RH2VvuKi0rrUJCnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AseYRWaydiegKgj5uzZgINe0ZiDuaWmLQGd1f4Tb+Jg1cVYMNyj+WvZXDdBdtz4ad
	 BmLl7xCm2+II06ynsn3pM560N8LhCEhhWwFcn8x4OEfHvpdS7bO0qOWVu3RUGvl8vz
	 jh5MMZRNj8sHROIZRr4ygGV9bOO4sJSEU6J7LcU0DfQshGvLFrMeNhp+iB6mN9TDgp
	 ZEZSrBRnPmq1YsiJge510G3Cihtz0xPNb49+wndPyeXd/28cCPvBsRb9ShIHgiEM3H
	 qT5POzrYBBp0PPtBusPoUUToVyuFOkFmFwiwH0Kktb4u7wBTlH41c4LzT8P3+VdClw
	 LDbtdw73LiYUA==
Date: Tue, 1 Dec 2026 12:31:16 +0100
From: Thorsten Blum <blum@kernel.org>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] crypto: atmel-ecc - fix missing ECDH public key
 validation
Message-ID: <aw6wBOW7dJPUa45S@kernel.org>
References: <20261130124327.200984-1-rc4d5a@protonmail.com>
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
In-Reply-To: <20261130124327.200984-1-rc4d5a@protonmail.com>

On Mon, Nov 30, 2026 at 12:43:51PM +0000, Ryan Prinz wrote:
> atmel_ecdh_compute_shared_secret() passes the peer's ECDH public point
> to the ATECC508A/608A/608B secure element without software validation;
> only req->src_len is checked.
> 
> Validate the point in software before it reaches the I2C command, the
> same check crypto_ecdh_shared_secret() performs for the generic
> "ecdh-nist-p256" implementation: call ecc_is_pubkey_valid_partial()
> and reject the request if it fails.
> 
> Fixes: 11105693fa05 ("crypto: atmel-ecc - introduce Microchip / Atmel ECC driver")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

The software validation looks good to me.

Reviewed-by: Thorsten Blum <blum@kernel.org>

Herbert, since hardware validation of the public key remains unknown,
would you keep the Fixes: tag or treat this as hardening?

Thanks,
Thorsten
