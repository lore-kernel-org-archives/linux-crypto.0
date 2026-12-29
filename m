Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798576380;
	b=K6A9glsVhsOk4ufknLpcxHsPKTBHLW4GM729vaABLVjH8d4Kz/Ojc8JxBO++FdDip5rE
	 TbUVtHCLeb2pphJraDcl1xUIRPXy9RGaEdHyQlCVxcM65Z8nxyZ5aDRv7K3ejoEkhtfxr
	 p3AmI4Mf6a2iKF0ZOJnMHIWDIPYRaTCZrVrzK1Gzbf6YVgs8DrpvYgtPW+0Pr3dKF1LWb
	 Z8FIch+lFQ6xAo5EFZuIKbAJmlJi2WU5skEpQGtxGnxF9//G22IPbctX1WqdRN9upDEWQ
	 HaeB3nIwf0imVMf2zsxwKnAmIfMtLo+cC1SyPWF6EZUru6b6X3Gej2Cy2fNuhJwaBSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576380;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=;
	b=QMeFsVz0252rQ1fxtdf241r8kwD41r8HL3vzZcI9hPoG0Ji/QmY4QnWDa1a3EDJYTHHJ
	 oUxJ/IlkvX0plqDUsoabQ1qSPKTYjitCpnq+2yY9qF+F/BBnbeCe2IkcD/zTUhKPt7aS1
	 xM9mJ4JLjCb+pXFhdzyfYqFcF1fRw+rRDhmfYdJSJfCa4R2CglTpaysPHNceP4ngzZU7u
	 i4yiNu9pXDLWPI+dGFjRMPlZnYlW/5aFAkQWomnyj91h1rwG077kQeqC4Q84AbBCDabrn
	 s9zHVZHPFzCo17ld3yNglu9QKwUDyqbPbm2OUciwJ1VaNNolf8Jsw2tg+FPXT1MNHBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=N4Zvjh9E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F9D606A31F;
	Tue, 29 Dec 2026 20:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=N4Zvjh9E
ARC-Seal: i=1; a=rsa-sha256; t=1798576356; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZFB0PqaXWV0yRR96uK56BgQm6+QoNkcbKnW0Y8wMUcbiqaVj3AuOxftGvEA8UqPI56VVVDZyUR2OfF+MeMR4xPvkKtiXb0FvPouyDRR05a8A0z+2WuPjuZG9mb5alWsaf5482j2QGoSLdhmJDFmxBuTFDoXuhkD/myzsLzT5xec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798576356; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; 
	b=RTWGAKFajKAfLuew7uBQKY1RTfQIiagJXZ//kaK5PDBHnZAo8oi2KpOh/Je5sp3CMlGD6f8Zh+m4LmhDdC4+pSxwaFV6OdxtILa6T3EnrWfgQRDXYdCVPFsguAU5lGhuZ+bRB11Pj0HG1ucLyCOTUAgki4+iPnEOzLw83l2j01w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=N4Zvjh9EIMx92pLT+VizIzppzjNm2x3SrFGmvYMHkaAreeNHV2h8mrB751udp4u7FJOomcGxnV7fVGPdgKzIjE+V+/MXm3wDSppd1CmQ2kiydc40g/586cnBl5ur3vrbCtGgWQWubHwwqxpetZyIEP7tL2r/aY1EC4OPEi2GcgU=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798576355152426.20396546823406;
	Tue, 29 Dec 2026 12:32:35 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into lib/crypto/
Date: Tue, 29 Dec 2026 12:32:30 -0800
Message-ID: <20261229203230.21820-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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
X-ZohoMailClient: External

I tested the common changes and the arm64 CE paths in a KVM guest. AES
and GHASH KUnit passed with KASAN and lockdep. dm-crypt wrote the same
ciphertext as before with XTS and ESSIV.

On dm-crypt with the workqueues off XTS was no slower. ESSIV reads with
512 byte sectors were 6% to 7% slower.

I also unlocked a LUKS root from an Ubuntu 24.04 initramfs with the
removed modules listed in it.

I checked sashiko's Kconfig point on patch 15 and it holds. I ran
olddefconfig on a minimal config with DM_CRYPT and
CRYPTO_AES_ARM64_CE_BLK and got neither CRYPTO_AES nor CRYPTO_XTS. I saw
no such problem with a config based on the arm64 defconfig.

Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64 CE, patches 1, 4-7, 9-10, 12-18, 40

Thanks
Laveesh
