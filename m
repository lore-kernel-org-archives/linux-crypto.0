Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745678;
	b=b21SrZlwzJhN7sjaqHuQB2qi/q/bpTOtP7rimTOAHMcLSy+C8ALlwG+xjfsxMu5YMPsU
	 6jAHNjgEvVUHdVGIrthpcdCn0hKMmlhOtwy/CJXDobL7lH9gUoXU71hLmr0Nt+QZKpJ3j
	 7CSq9gnl1soMg957n7yxJ6bcbDcOKoc5ItitkpWL44y9FZCgGbYnGr7vwMWqZbNvjkMMm
	 OXxoit/ZUi83di90kOiPV44ojRclsG1RYh+uj7u3juJySc1JMlqzPLCQjJvDiDkGSgoQx
	 Yu3MpLjSqcagI9YFgdQFOPnpNHMCfEQczVq5he4Vtw0XYBfPpeGfJbRD2Kc+1ZYIwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ompMM2sdC1FowuqMSVEaq/MJx109v4fCvGxG78BE6M=;
	b=KDwz7OI1/7ITwghA0jFLPGePfkv/WyU9ggfAcxA5YiAg9itgSl18ZjCRgJiuKff6Qr9T
	 hJQXUbRLeqdZ7243k91Evy/lranNiORowzAJp43py2tMsEHYZLIf1MyZNVVpSZoc8AO41
	 fzt7KGP48rVtRePqlq224QHjQiwkzZVxl8ZtZSOqm0A/1VyutrHUPswB0Y2lOjjYnsApV
	 ogGcdo3BCHSTx3vyVXB2wLKZwS0X4hf3sMSnYr9vN3OOIuW4XE+kF8gx14YjQufDioFJ8
	 e/EX82FG8dj+oHYcstXyHJ2Xcy7uys/Zw/6SupFF3fGaLrzaECjgjqnX+dXymGXhJoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owVAO6Pg;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59930606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 19:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59930606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owVAO6Pg
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38acbc73b74so7997505eec.0
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 11:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745677; x=1799350477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ompMM2sdC1FowuqMSVEaq/MJx109v4fCvGxG78BE6M=;
        b=owVAO6PglCIISMLnFPgdkJz51UdcJ+FydxCbRyMr9dhbqbdX/gn/8WtdhED0ry8B9u
         qmEovwnrnqSOxqjwjVpzD4TH+J1kLwdDSRUr1o4bywgm4EwhJJtjs4+bNVM4FlyhgtPV
         Wdwb1uys9nVD08QVN6CTiu+qTS95qIj7dXzWz+P92uH1eY9q+KEaFvpWpfH15YbbL6TY
         w3H9tRsdVqHsxAkgL4QFGSSafYGy4DzWml7Tx8VTl8HsRoDe9e1TJAoIfguDp3Cw3a1U
         Va5JFYmfN8PUwpNxPmEsORA3ZrknZCIwuEOkKmU9V+Bg3n2zt7JAj+V4v1JeOY4XscIG
         oXgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745677; x=1799350477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ompMM2sdC1FowuqMSVEaq/MJx109v4fCvGxG78BE6M=;
        b=jCjp5XKGiOlusjubWKZFhFnW6cMkA+/panLrSheUoPyAqTdQ03N6v+L0M2Uuidp+in
         7a8fDE5tZVU+BWo1xDNDveFhuy3rex7mA68aFi8ia33NRc/HrKv6sK8ctwsyjrZfSCsO
         PtesuFvG3lpu11vdGQqTfysGRu4vkF0QgbhzEJejaOnzlQzear34TnOoU8xihfynxe+T
         vhla6EjriaIsEygybPn3rROOuh1I7uTNk9+eWLFzr18UJgHCW6o60casLdSPp/iq/gOW
         h9v02/yHA802Xk9nLFzCRmOPP1kyIpnkB8MBgX3Z2sE5+aihum5L4b9SJaEQYHqC86Ue
         0xBg==
X-Forwarded-Encrypted: i=1; AL+hErF0mampjxXj39eG5dhZOSbPaRymDDQLchLUFzJJUF3CYkQKi0vo8QxOqVtk5ACjAO/+Ly4uDxN5/4bEQos=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUcULOb3IrxhfFGYLgr+pl+Cu5SJ7Gwj86IE6EQfDwC0m0omsZ
	lpSwvFCJ4Za2o6GPIrFJ3t2VL/Lw2/ejVhE2Vo3xvgDXYNWxrPnaxraq
X-Gm-Gg: AZFdTZcsoctQgdwYSISmjVou68OyjaplSTkXEKUBnBAGm7k+Yl2TUhTEDcVKeFXBCzp
	clumhgKKqfHsnHTaDyNgHJwKWI0s9lYI5IYU/zPsVzbBtgwEcshtGGcRLEfKJIxWScoXIq0QaRY
	NUz59EtxEPti1T4brxTrGvuLeESkspc6OCyr6XEosBkhI/pSFCnF2P/sqApI9ETPyVUBcuIS1Cj
	5p0X4Prf0tM7Zm/t7b4OF9vYfNQJ6x7zt67eJ/TeUHkyq66Xw5lDQa2jNjEqTV+TlChJ/MIN1ii
	MMU31SrSo7B+CdZEY1koRBPY/rK8Lc5msNC+ln1qyxfa1RSrBPL/NhR0/znfcKXBkAEeARTMYY1
	ZMyq4QdK8bwg7VAsBftiwy5p6Cg8kaZznafrJegnEW6PMHXbwZ4g61gA/Sf64opY6zn8k56NPR3
	cTAiSGyEND3Wbsjppu+5THyIHCMVKtkvu/0f+epfImNdzt+P8mYvNWgAbTv3owE+iR83PZCws4A
	DiUy8jlCEAylOhR+LLlYU6dv6W8O+IXJY0n3AhqhNZbjgR2PNl/v6TIHEtDptLkWySdfLtGitCb
	U+up9WXJ4WNR5EPmov0eUCtOT1IyKrw0vvijIi39I4w6C2dFT7JEHznwpdDWXr7Q+1CMFh/+
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr48971114eec.11.1798745677261;
        Thu, 31 Dec 2026 11:34:37 -0800 (PST)
Received: from raiz ([45.251.35.93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67206521eec.26.2026.12.31.11.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:34:36 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH 0/3] crypto: Fix and harden the NETLINK_CRYPTO
Date: Fri,  1 Jan 2027 01:04:21 +0530
Message-ID: <20261231193424.39466-1-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series has three independent fixes for crypto/crypto_user.c, found
during the review of NETLINK_CRYPTO configuration interface. The patches
do not depend on each other.  

Patch 1, Reject messages with type below CRYPTO_MSG_BASE. Such a type
would index crypto_msg_min[] and crypto_dispatch[] out of bounds. It is
unreachable today only because NLMSG_MIN_TYPE happens to equal
CRYPTO_MSG_BASE.

Patch 2, Account for netlink framing in the dump size estimate.
CRYPTO_REPORT_MAXSIZE counts the payload structs only, so the per
algorithm estimate is 28 bytes short of the real worst case record.

Patch 3, Require a priority attribute for UPDATEALG. Without one, the
handler tears down every instance spawned from the target algorithm
while updating nothing.

Thanks,
Mohamad Raizudeen

Mohamad Raizudeen (3):
  crypto: Reject messages with type below CRYPTO_MSG_BASE
  crypto: Account for netlink framing in dump size estimate
  crypto: Require a priority attribute for UPDATEALG

 crypto/crypto_user.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

-- 
2.53.0

