Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018163;
	b=HVYneE0Tu0Fd98Y1vTP6e4d280or/UAdZCtzcIJxSsw4VHkICBG/v0bcht6u/jihh1+y
	 E8YmBoPpUVXRvezvZeR9BrGPsjyrKZEfqKzZ8gnEpleVPZV3dkxlagWVU1JX8qvDt/IAI
	 MTG0sKKlJj92OvaP3tmNoi6f8P5G2QQ+oW2gFhYcxxaqh60hhmQa+/IXt1XYU0yiApBej
	 dM5IpvEotUPeX0FVp2ayNwlU8E6jwIRVq447fnxympSr/G6RMgkG9kRzsR4sQOUnsOIqe
	 NoMtG9wxE2qRbP3cqHAvdm45FC8yVUOXGr50sf7O5TWGK+Y+1ot2dCzS/VDkMWvJhWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018163;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=R9ig1m1cixkZu4FBiJaqrLX7/liYl998fnE6OsNdR9c=;
	b=0vYoFvm9523BXqW3Wh0Dd5Cqqa15gHptwPMFBkCG5MxAR5b6vEFE62K/e0U2XAfBTsRK
	 82joFqJ/GSFbgSGUBV2NvSBZTzEAdH7aTbEw7Ag8uj4Q34oX6aXH2KY/Jn+qpOuuVgn+L
	 wPlunnrY0uW9vdnwJrZzDulbEvevqjPOKkOAcmg5VZ/vy93zfy0omyE49EiKDYmjqtyTS
	 rtvYdBZHCmkL8sNELe0ddZbP45uGlwQC89OomSa6oNByeZAsFe6A4UTDO56GbYQ263iaF
	 udTH3e5hgAFk6sr/XjTMz2LjjphadbctKsX3hqsFY1xzoe0CCigKAAAqrw565lB2FGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=H5FhPsRA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31E7606A31C;
	Mon, 30 Nov 2026 05:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=H5FhPsRA
ARC-Seal: i=1; a=rsa-sha256; t=1796018150; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dDZy3CXDhvHePm+jZ0wKNqch/e0Jervsy1shEl7Jja51c2xj92sA5YJxmm0Lzi5I7UVdN02kRrzkMOZkLiZmvwgmiE74u3JbDf8fK8RV2/poUD2u22Gkbl/S503FTVBSSK8b57JuBxzSP1pdLHPwJRQkAw/F/Bnrz3EKYaJ/etw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796018150; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=R9ig1m1cixkZu4FBiJaqrLX7/liYl998fnE6OsNdR9c=; 
	b=arVoECXDh8Pvm4Wc4P881rYPApUj+1haM3hbBTXcX6fmteaFkuFHGZ3bAS2r16T8b7ArTpDKMimtvRv0KrKH8JFFbQxzQdyzMVqv5Hi2/C3B1DOpxEqV8PWyk7Wq2h5NfYj1BgoZZxcdqXiomHkbCsRXyY+AOW0mrSFVIP2cuNo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=H5FhPsRAaNVt7un8QoQdaPx1/c3ORFd7zj/nNBwxd6/IvWs3C0gt+QikIseC6pM1nGE8z0q/PN9vQ0W5EXH4anQkz9m0+EGnvp7EpOcrEGAaaHHBLXcbq4zxMB8vItUPP25nB6Dz/GFJMIvpDIoU5XWFe3Wky46KWi1GBYz3orQ=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=R9ig1m1cixkZu4FBiJaqrLX7/liYl998fnE6OsNdR9c=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796018146762863.5917491847794;
	Sun, 29 Nov 2026 21:55:46 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] crypto: adiantum - Use the ChaCha library
Date: Sun, 29 Nov 2026 21:55:36 -0800
Message-ID: <20261130055539.8278-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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

This series makes adiantum call the ChaCha library directly
instead of going through a crypto_skcipher child.

This came out of a conversation on another patch:
https://lore.kernel.org/all/20261127184407.GB1974@quark/

I used an LLM for research, the first draft, review and tests.
I did the final code changes and reviews myself.

Laveesh Bansal (3):
  crypto: testmgr - Add Adiantum vectors with a partial last ChaCha
    block
  crypto: adiantum - Derive the subkeys with the ChaCha library
  crypto: adiantum - Use the ChaCha library for the stream cipher

 crypto/Kconfig    |   3 +-
 crypto/adiantum.c | 229 ++++++++---------
 crypto/testmgr.h  | 644 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 758 insertions(+), 118 deletions(-)

I based this series on commit Id 9fb9278d13dca
from master branch of this tree:
https://git.kernel.org/pub/scm/linux/kernel/git/herbert/cryptodev-2.6.git

This series applies on top of the following:
  - setkey: https://lore.kernel.org/all/20261125013553.94480-1-ebiggers@kernel.org/
  - aeslib: https://lore.kernel.org/all/20261125032407.126634-1-ebiggers@kernel.org/

base-commit: 9fb9278d13dca54ce7ecd3254c7df8839e59f03d
prerequisite-patch-id: 5268ec1436ad909487f950765a39a0cc6eac0c6a
prerequisite-patch-id: 0edefdce5d51065803ab84e3492634dcb9e0e53e
-- 
2.43.0

