Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978823;
	b=zI/jpNWgpSbikb+A5y1SuDhkf1mu4o1ekS1dPzroAByJYJ6ToaleJmBVkugTxG4Mmwp7
	 f9du8zYJvka7yUpkPxmeaVZFIR/e+FsXjOSpGgA+ADD4TAKsQzeb2xb4DbRx1r9ofj8Br
	 1j/vgNwhrkTMQ8uX98Un4C8CSCu6MAl30yane9tUE41uSDTeW1328HpFT4/ViN61fYHms
	 uq4h1GC9CX228DDx8fLnHL+21W0sa9eObg+pTSZY/MEJyrpNjJAWqvXBXdh70/TBjuNOx
	 V7pZHD+rOz6Tl7UuhFR4brM7qYbBJsIjR+Lq6f9ihGJDmlIxZXwRKjQNxg5GoaoKhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hHVvm9niXxAj/J8VYpwz01UOC4hvdSUPUCy+7OdEttg=;
	b=vUcYzL7xHT3qz+g7CfM53xJCNFv9vzdtqQKvkTx2CiUbp/fuAN0uc2Co5AE55KUGtpek
	 2r8tOkBlFjpY4WzaGX2EmbUWMk5YsOD6MNSqCh5i/MYhxSnt8C2day+HcTKcIC4SDEA88
	 Ixw65VEzR+635Nd4dGDIDjPtlNAOX/labUn9GaqA41A2cJmS42PtYk7jBXotjXGSG39J3
	 /sZni3tw6HPIw0AOggRj0lPhMLj3EqaUiogCIJSVJkAqjIEUKEwVCP0tcwivyj5Pvf2sn
	 dr1SpbyTaEGgt4MFx7DUieV4yqb8jJMswyEvMNFBomY4f4YH3KgwRm8DerBowzi8qjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mifw5pSP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5393606A32C;
	Sun, 29 Nov 2026 19:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mifw5pSP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5A41F0089B;
	Sun, 29 Nov 2026 19:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978823;
	bh=hHVvm9niXxAj/J8VYpwz01UOC4hvdSUPUCy+7OdEttg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mifw5pSPI5xBvehyLziSvp+xb2XPhQNM4e6l7hzeuhcfLT/1uD61rN7L4bG1PZ/IU
	 3nhETP5QpszThNzsQJC8434LZ1bo0naqQy/aa4pmynYtrNr4CoNmkrvtqdJh/cEvQo
	 QegLMXcbb8oKjaQ1pCBWq0xvo4Uq9BkXEqjh+2NaB53gWu8YIlC9kGspWPu7Tv6Uwx
	 BCuzg+EPXhljfOOYm4GezqAkGJFDlYxaVR2tQyWLzv2yngZZUbxOInGg3LI/Rni6JM
	 QwmTHeEhGzfwTywM/sdn91VT6v05uDW7K3YK+jmBlG1XWTnkNrZwlbZKG3LhRDXHnS
	 i6QF1BaCInK9Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sam James <sam@gentoo.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	leitao@debian.org,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
Date: Sun, 29 Nov 2026 13:59:42 -0500
Message-ID: <2026-11-28-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]

This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
nx_crypto_ctx_exit argument") rather than the upstream diff: only
nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?

-- 
Thanks,
Sasha
