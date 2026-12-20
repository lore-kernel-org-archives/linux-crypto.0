Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735102;
	b=QQQGK3CVbrPBi7+oxv+C2x9xXbacJQPeO8q5CWkj6buZ7KyRowOYx9bSjN3yHcwZckEW
	 2RRHEF+E2+KRRONRCWYuZbS9CEq/Nsfi9pOIKEwNpjXWNy8z9DVKOsPpJI8cCGK8f4Frv
	 Wn1igbUS08iSMSTj79Fe4G7f52upRb9YN3EocXlNsshF+7iLlvSzERZPRR9gx6Srkwg9T
	 uS9X41LK0sDjzHMZR7UbfqgCaHiYvIl12EcKx7aG/REcwJlCgRl7tONEygsl1gLsmMlfv
	 Mu3EvTNu8JIPMl/ATe1FzMgQWr/sRDSB4cuWUdJ/pgla/iX4Q9MtwyHnZ21Ake0CHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a835HsA5TaqKN4aIBagzUpTeHcwOzMMdyiAnjoF7Fkc=;
	b=EtfW3Cdd1iat71Cn36sgxwK8ZyzXcRJRwDyNA7eg7RWlJuPHj3N8RXMWZLjX3JfdDPQ1
	 y0D8JdY7gm7NDl0eZS2RJn0/UR1lcRO5qoO1Md0tReLxM+8xa/qq4j0+iTgDlzHvwZBYD
	 Fx2+f3RHVYKFBXRQzxR3CVDwNKO+9LFgCfh7NGTjZfy3/m2RRNvM9hxmwiqlUF6GvVvq6
	 jkq1CtVcLf/htmt+E3w7SZF8WpNECJqhZMbIgzv3Ol98hSGy5CAhe/My9bzxkgfwQpG18
	 Nd+OjChHh+I8Php3EFqbME4yW3e6K4JrfGjzRoBo5XQa4A1xM9RnEbWVe7hUFwzi4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5XBxeLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB607606A31A;
	Sun, 20 Dec 2026 02:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5XBxeLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE771F000D9;
	Sun, 20 Dec 2026 02:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797735102;
	bh=a835HsA5TaqKN4aIBagzUpTeHcwOzMMdyiAnjoF7Fkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D5XBxeLui7fjCbagrHDHNlLVHxawKYrawWTUB/QgxsyQxrQ3DA54qjncrs5478J/3
	 AbMBj0WBy2sdEkZs7YAweVjMETFb5lDDVQRZYvT8N1QW9IWxQRHDPK1nR/73m11X29
	 Mx01MYAw62G1LXfLaHe7CWVS5/w4vtwiriGtLEdfFH3tmBqukUi6D4nA4eCoi+6m+M
	 oD8Rloz007xyK1MWspiimvXMtTR+KCUnlVtbEjei4SOp+5Ybgz4adkDbD7qH+56Jot
	 117kjdOCeZk7FM7qy/IRe21zpKAIfDqhO0TzS9czN0wRy2otkcubKjJRzkHShn8xB2
	 PXEA2uwoP/zCA==
Message-ID: <sashiko-outbox-280052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/25] tpm2-sessions: Drop TPM2_NAME_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ard
 Biesheuvel" <ardb@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1Mg?=
 =?utf-8?b?R1JPVVAp?= <chleroy@kernel.org>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jasob
 Gunthorpe" <jason.gunthorpe@obsidianresearch.com>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Kees Cook" <kees@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Nicholas Piggin" <npiggin@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Stefan Berger" <stefanb@linux.vnet.ibm.com>, "Jarkko
 Sakkinen" <jarkko.sakkinen@opinsys.fi>, "Jonathan McDowell" <noodles@meta.com>
In-Reply-To: <20261220023749.2382873-17-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-17-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 02:51:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: commit message inaccurately claims to update struct
  tpm2_auth
--

commit d1d9c050fc5d1f94fde07bc56fb3adaf594cec3d
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm2-sessions: Drop TPM2_NAME_SIZE

This commit drops TPM2_NAME_SIZE, switches chip->null_key_name to
TPM2_NULL_NAME_SIZE, updates null_name_show() to use
sizeof(chip->null_key_name), and defines TPM2_MAX_NAME_SIZE and
TPM2_NULL_NAME_SIZE in terms of sizeof(u16).

> TPM2_NAME_SIZE conflates the size of the NULL primary's name with the
> maximum size of an object name. Use TPM2_NULL_NAME_SIZE for the former and
> TPM2_MAX_NAME_SIZE for the name buffers in struct tpm2_auth.

[Severity: Low]
Is the commit message accurate about updating struct tpm2_auth?

This patch does not touch struct tpm2_auth or
drivers/char/tpm/tpm2-sessions.c.  The name buffers in struct tpm2_auth
already use TPM2_MAX_NAME_SIZE from the earlier commit "tpm2-sessions:
Resolve handle names before building commands".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220023749.2382=
873-1-jarkko@kernel.org?part=3D16
