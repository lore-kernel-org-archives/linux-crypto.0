Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142566;
	b=ZcUoWrRiq4QWK+N5O+XaQz+LVeBX0sWHPipocpk3zhfZVJ7rYm0UcGLuK+jq7K6PDEDf
	 bEE5Im6axVgzxaVhZY58DrmnpjNd2Rn276Z5bdPelIAqZEIJ3LpqOv9xZMi8ZvVoU7HBZ
	 tgKxab+Shl2DDXF4ZvYywBRZ2pMO6DNRpke8I1/E8uHppX+CezdlO5en/XZHRGdZnqSlH
	 t2oN0S9MRPU+3Fjck5ndIBHpJYc2nLTX1hlrbkplgttEBIALIzMjOogxMCSSp6qceToJ3
	 XXLvSPJZOSayQwb4wQ5zXK53t6ob89z+y+6swyUzlLfbReRtSYQGSAbUhMxNzhnJzow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=9a3k+VAMkVfIoD3QIB049oHPdbqAKxHQwlH2J6c4Kzg=;
	b=o4EeQTSJbdrYMeAmIxGYUR1mVuzDP8jxVAMYFkGf7tCI2AqdQlZFqeMDLq8rn3a0qbqU
	 DwymMG0J+ez48/H9Jvan4/A5wyc/JneKalu/nTaShCLotdfkzXZ7Q4KbDRYtBpPfxk+Aa
	 0VLh2QGgujowpBrsQA6WgS6SeHoMZEHrNj72+nezrMu0DNs6fugdndiaCVphgQxggRSXU
	 3qHkJA3g/4CnK41RPH541ojUPvBCvr7rsLBcf20DCDaS7OpByxluRFqlINSWbLKgXkB/j
	 cJe20qkOcTR2uNzLe5mMK3fPG+tX6T19GasIiJnEMi1xwpXgZRK77IxxSJWlhcIbZhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=GUcnMnAV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.16
Received: from sender6-op-o16.zoho.com (sender6-op-o16.zoho.com [165.173.180.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39310606A33A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39310606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=GUcnMnAV
ARC-Seal: i=1; a=rsa-sha256; t=1796142559; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Q/QXVQEIEXsFdlR9l5x5V+S7hfzZqavBMwTcgYoipmN9AwaeDY/N847XCWLGm5bvVSYDjJlxkWD/GOk+RTiQFHLKonrph7BglIF8KvdiRn7KBwdxNCUjt/sjW8mAqkK8nupyTSkxrNArzzqIqGO2PFRfP6eneiFVM0hMh67EZKY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796142559; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9a3k+VAMkVfIoD3QIB049oHPdbqAKxHQwlH2J6c4Kzg=; 
	b=RJQWUDpwYnM/yH7mzs0fTrl/mWSIZVYYmmuAofYGcMtao6VncjRWSqppBFiO74ft80cLcNX65mufEV3DxROkfPuDgR5eHMBS4d9YhXJ44/7L8hAq50cgexw7llz+TrqJThsrKpkZ07JZwuscOHFpnHXVeeLjt0/YSi75ezdUnGI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=GUcnMnAVfK42XOvzB+t8eyuuiUmJP2VdQMPBKanVaMdtPKZB8gnTboUITaIXW9lrpYaqjcSHF12WmLFGajX3uFuDOe0tt1Yj4G8DARRzvZRCPdid9eaI134IR9oFVJa6GvN0FLY0AXApr1Jh/+kEl1M2q3KnWHqd2lVPDp+sMOE=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=9a3k+VAMkVfIoD3QIB049oHPdbqAKxHQwlH2J6c4Kzg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796142557057255.47386071581104;
	Tue, 1 Dec 2026 08:29:17 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: adiantum - Use the AES library
Date: Tue,  1 Dec 2026 08:28:54 -0800
Message-ID: <20261201162854.2416-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261125032407.126634-1-ebiggers@kernel.org>
References: <20261125032407.126634-1-ebiggers@kernel.org>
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

Hi Eric

This line at the end of adiantum.c is no longer needed as your patch
removed all the crypto_cipher_*() calls.

	MODULE_IMPORT_NS("CRYPTO_INTERNAL");

Thanks
Laveesh
