Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046984;
	b=MiZhRuBZxvPXy3uvSqIkzcZkcJTu4hgj50NSD9q5v8r69DzwXB1H+48qISvj149SkVfi
	 m091aJripO3bHGRMPbUrMXksebfjDl7NmaglQVT7AN8HFDEMEbGgJhLEdvOcjoW9ALkm2
	 65Gy7McmPyUoRqlqbCWp7EvhjAkGzVn+kfh3hrwc6lj5mr4zL9MJvE0zKFtrItfweVDmM
	 UY5jndYlze7IprprqMNz3QjEIZ3eUkPZlby3aLPkA/8Lb3U9wdqKBNvmlmoc7cPjn7Nfa
	 Q/pa7S5/Bicqa3sqNxuYrB2DnoRhzC/PjO6lNYAM3Kz8Vtwtogi67MTq4Nbb3jWP4Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046984;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=r+/8b0sDlusNF2hj8R4RixQHVtiBx3gnC9qDqaju9Y4=;
	b=gWxLRn40sOvdS1NOHosA1MjKoOT2RFyA6O6fwJQCkW9u67yg2Rlw0+kPg54+3yTN7G+Z
	 IrhSCACZdzWX2+PwPR5DBFOT/tiuB+26xjFELkNSVUplE6yR67kDN59MlTyOOwy8f1orG
	 SxyttdZyZV4UgD/zs7eCWmWYQjr1DUlA6uBkKyz//3nW3JJn6VfrIMQQ9twgd8DhVA48k
	 y/pEzQmglv6PKlt7lhFzC/SHjc8kWxBNkVMCgXuiWNciTF81QrWpbF/CY/y6Brm2NBmmE
	 LRBVFNzK5hibHooR5ioDmpmh8/YXqxO2zjCTB1TwCTJmLHxTV9gGiMVYFIN43fA50Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="E/yps9Yf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1035606A681;
	Wed, 23 Dec 2026 17:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1035606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=E/yps9Yf
ARC-Seal: i=1; a=rsa-sha256; t=1798046936; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DHpGWRPzJVP6YLEtCpqn74x8DtBuGchs96rCXnjDnZQbsrAeVfIiri9il1IL4yYfcwRrG5BaFX0Z9tWgghLQhrLze9H6xEsjmWxGb1VQf7B1NV3Bv2v9AdpCazcXfWwPgbGEG7HBfPHEVg2F4L88dUYpBVGfIIEfpn5iNFbplAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798046936; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=r+/8b0sDlusNF2hj8R4RixQHVtiBx3gnC9qDqaju9Y4=; 
	b=al0LZtCWyvQVriIh0lLCCMXpCqSufGd4X3FyxBSMZWaS+auKeISnmd2u4muRC5cxzh/CsXqdjaiV/goN3u2OC+3cuSLZk2dqbJQYBrFyzgAOkPux1CiIkMOp8fn9PXXk+NW2Q7eDDft6ypQLb7J4U/6ZGBaHd9f5/ibczhMZGvk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=E/yps9YfiKDvwIZYHJFGQyft0Coilb3bPFR/dqIOyN/Db/3j/OMyhfmt18GX2Y46WNSCSnPEGg1m4Lz6lafmGklcqPJjQPnflYlm2yvkldug1AybF2Q+bAd962ftKWsigC9YDUCt6sC/1MR59QEilklbA5pHf2SeotrFgfo51sM=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=r+/8b0sDlusNF2hj8R4RixQHVtiBx3gnC9qDqaju9Y4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798046927997999.6267752614445;
	Wed, 23 Dec 2026 09:28:47 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Milan Broz <gmazyland@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE
Date: Wed, 23 Dec 2026 09:28:38 -0800
Message-ID: <a0c11912836f924bd8b47d885f52c8e74af29ce7.1798010647.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798010647.git.laveeshb@laveeshbansal.com>
References: <cover.1798010647.git.laveeshb@laveeshbansal.com>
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

Nothing depends on CRYPTO_USER_API_ENABLE_OBSOLETE any more. Remove it.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
 crypto/Kconfig | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/crypto/Kconfig b/crypto/Kconfig
index 9874c503f2539..699e643554719 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -1250,15 +1250,6 @@ config CRYPTO_USER_API_AEAD
 
 	  See also Documentation/crypto/userspace-if.rst
 
-config CRYPTO_USER_API_ENABLE_OBSOLETE
-	bool "Obsolete cryptographic algorithms"
-	depends on CRYPTO_USER_API
-	default y
-	help
-	  Allow obsolete cryptographic algorithms to be selected that have
-	  already been phased out from internal use by the kernel, and are
-	  only useful for userspace clients that still rely on them.
-
 endmenu
 
 if !KMSAN # avoid false positives from assembly
-- 
2.43.0

