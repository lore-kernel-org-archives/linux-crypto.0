Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798219295;
	b=CI4eLt/vAQ+klGAOMlN97cFkRxFT/ELsI7N92rex11RbwPsHSD6GY1s5MFxeo56ClWQR
	 X5AiVOeyx3mjZsYHmVZq64chcJwHelpYlLpTM2eO8mEQ7TiD7XLZyLFOP+YUJxPivDY7W
	 ML3O1FWTWa6Zgqo6uXvGfTnD77/MSW9bksSlsM4ogtt58i6RgdSJjaR9EnUZUwZizWQ9m
	 qw0frBzL7S01qOEYvjRhTuP+7ptlYJYN/DzqEvzsnk+p6EwZ37kcSbEzG6hwg8UVtEEYk
	 cuT2gMjJ4hq0ju2dHvf7ehMG/NejsV2Gg4fKKNoYV5O6vZoykW2/fsKHZxpR549NEVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=cBkoi1ARgMI05m/dylAmyPIvTx9FrjsCpaSxnjvno0U=;
	b=jySd4VASrpeWJdPu8Ejnppdj0oXNH3I87EnReAYO+QOjq9s3kGwdrv699SdCDr7XqL4V
	 XvJ5qxmnoLa8STGIfe5VpgACkdrAn2B/+vMeKFG3Oao5pUIou7PxadGJptwcFf2Tdg5FY
	 F5sD7g0esKVZClpgrZnW0jFsOTOd7iGvz+d22FGgu7w4Imbofsud/WjumISc30C71cuU/
	 RSx9u6SWmj7jMYPJE14a0x/9ZtAPBQeDla33sw/DPY1z48F5zQlijMcC+cMT9yNG2b/bM
	 hNuOLcXfiL50MJangiM7QSe7yAO4Le8mPhRlZZrjlHHzF5sbKf4Jp0A2P+OMZmHEzYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="JPVl/mif";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01E9606A31A;
	Fri, 25 Dec 2026 17:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=JPVl/mif
ARC-Seal: i=1; a=rsa-sha256; t=1798219270; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fcCZdwU9rHI0Bo6BaZZmlATRwo/RPOhf2OfOK9e2F8vOtxRzQr6jm2moaUH/KAKC9D3dC5xt+h2KCurt1GXJ+y67ErqY5NFXW1Pvg5nweCCReEuvWWWH487N3XQiYZKVzwXX7KTqgofDeSPlzi1cGxeyev/s4ZmxvGwAA4tA8bk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798219270; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cBkoi1ARgMI05m/dylAmyPIvTx9FrjsCpaSxnjvno0U=; 
	b=PLGaC1qGmv5h2crvcklBrT6sjBAlDLUCncgpawVh9lwZ2OQ4c+G/k59Ns0jlOZdZoUBWCraTCaIw3wGWQdQL7b4DaIIEee30FSZf8oC4pf3f0dZpEM4Ef2VdjN3CtpO5B3KxLVvu0lCvfs6Y6KdOFcIPIVjxJvv1lnIsCROjecY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=JPVl/mifkIwM9ptqtycv/wdKlJ0flYovxJJNTf0uK1bFh6wcZxQzn8oQG2/WAXBKutBk+1hlP2BWEcYKMxyoCpaltPY2WH3YGBejGZDvklbAiI+BPqrPXVy200VEcLvTvnoNCe52MOw60jMPT0Lw42Q836BDFKBvu6vroSRnYtY=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=cBkoi1ARgMI05m/dylAmyPIvTx9FrjsCpaSxnjvno0U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798219268308294.3915060884941;
	Fri, 25 Dec 2026 09:21:08 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>,
	David Howells <dhowells@redhat.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ignat Korchagin <ignat@linux.win>,
	James Morris <jmorris@namei.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional CONFIG_ASYMMETRIC_KEY_PKEY
Date: Fri, 25 Dec 2026 09:20:42 -0800
Message-ID: <20261225172042.51871-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214194105.GB39885@google.com>
References: <20261214194105.GB39885@google.com>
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

On Mon, Dec 14, 2026 at 07:41:05PM +0000, Eric Biggers wrote:
> So the kernel could make KEYCTL_PKEY_*
> require CAP_NET_ADMIN in the initial user namespace by default, which
> could be controlled by a keyctl_pkey_restrict sysctl.

I am planning to work on this and send a patch. If someone is already
doing it please let me know.

Thanks
Laveesh
