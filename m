Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843198;
	b=QLMkEIoTHWrpQKspjV2X03B/OQVhfSIoc6tEdTUEtgmYksNB1sHstZx1tFhMt921Q066
	 Y/YwFEUEBgkPAsMBVgQqDki220+0ft5yK+Z4vHpcrkpI3Hr2hEyYdK7pC/CVupESKtvGK
	 4+bznr0WMY8mc3N/wuIZVxCT9VLgHaTlfrvSaJJiUnQPjIUvJCBdEEiCy6LZJTZXwCl5E
	 0vYvrVzJ/okk3pXYxuoDsUkMgngjh2eLKax3yI+98jP7xtrD6yoyL3ZwDndUPpvOyp4ym
	 noawehs8VjO6nApAhowAPVoSUJrWfLsp8pGWJLKYy12Gfc5cMNr2spxpuDKXbCEa6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1rYS4PAVN99rRVqTTK9aaTtArU4shRZUCJtg/6hSxeM=;
	b=BsqSrzGHzIDiZjQlfbvUL+1il8kNWJV7ts/d9zfDbB9MPpbWL+jAYrjLOmGQDLBGst/v
	 fQPC1rlQ74++Stjs2J5u1bTr0sJe2xme8STA6La4xOdTv9CboWKWhgbNXf3RttkSqGCaE
	 PXXKLDDbvNBzisjr4hNdxS9DO2QRKNk3GqftpDyF6ChO7uQWGwYfJm1DjiEwNnfjhU+l5
	 uFRwEcP7YVywWLeaOLc6JsNfqtYlVIQEieEQK+fVwC2urxK8nqphwD2X7H2DLuJCq54he
	 v+PrL5MWthWpwROTqYqDbP4k9cdSPcUBDk9qIKm2FZtB/VuVwGZPM/XBP8u1lxfkdZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Tq5rQu;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4D8606A334
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4D8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Tq5rQu
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso2560941c88.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843197; x=1798447997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1rYS4PAVN99rRVqTTK9aaTtArU4shRZUCJtg/6hSxeM=;
        b=t5Tq5rQu/jCPXgCC/2LikVHB7b1u4G3dK/5PL3KrnUDcMp4cBLxz1tJyxryiCscGLQ
         dWI9b5qLnVLn7nki2vw9UCBzWI5aQYLcLCviWTreF8sIET+A7tx373hwtnEOwNPGAD48
         9LW3ttdBp3fwQRWq+FmJHb9oBch8RC8z7VqnK6YmEMCrNhGUwOf0MWkMImHkPnBi0/nF
         sufYM8w4wLdS9FUkzfXRms28sxSdizJRVXy6OBHucB6/xSvHuHqiOZDfdrkP2va87YL8
         Fd+HzSVBB1iT1uZ1KJLjqvQ67JUFU3hq5JJl2oAmCO0LDwXsyIDgHljtkl0hwgoOiOsb
         pA7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843197; x=1798447997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rYS4PAVN99rRVqTTK9aaTtArU4shRZUCJtg/6hSxeM=;
        b=u2vtj6Sl10bRPT+Xe4xvqkActj3QWogbukGJ++V4wezKaLaQ0Sd0WeHDDuyCc6fYqo
         0VGI2enUsfUly2mSFmQ47+HZX/abE3oTZ0zTvvx420XYfRl8Sldje+BxMYdpDgc6aJfU
         pOz1HnoXt/TtQvG4qPVer3+83JZlCEBBjNdlU/pkCl4Gtr0jDldmURss66o5DrY3wch0
         bHaHiBHJRGeY+62sVYnShWSITgPDIIZgxj1zcbSIqoArvXIhjvgRMiTAu18OdBFs21ZG
         WTEmwIlOfg5E2oCF5jDKKBhBz7h+Dl7mNxa6wTl9khsBALifD4tbSho2KVcDWeies1vS
         HCsA==
X-Forwarded-Encrypted: i=1; AL+hErFmkIKTTuCjxb7vYp0k3yLg1yh0X10RnZM1DgYWqLG/dAd78ZwIuHpfkubcVg3bVryWe+Ueh4a0tBNkj0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVKKAnaThhjUxpxDOvT3CPYsrhTSnUnBI/9x/qAySDU8U6IRDV
	egLIA2QGUEbULBByHaYdV3BzhZ875oeUu4e+vl+71A5Z3HtZ2a0odVcF
X-Gm-Gg: AZFdTZdlqfzyqqv7OyAdsSPk/Ymv7+jFJvpFk6AbsSbwxNkYt+HDI83XHDZvTPsnvk2
	OlM7Pes7vHN+H8jvS3t2iadZCqRuyZqqBqNPLfddpC0gbmdZMV1xmTsMiuZOJ1dPcFFTvGVbmYF
	YGDooCnVPCjib2mlJQ11U3L3/k6ZnQnRCyQRe8NTygVxVGEEJo4g2bzLvd6UGVd4AKbwVUwd3nv
	BeN0Tnnu+CgWyp7uHjc3FVJyCBwKE3hNQaswk1PZSb4BIEEOC2eXVfB+1FdSx+AVOvGcamkLju3
	4T9r3haXCxsh5NrYjsp0rtLuxH9Ga10u544Mk8TiJ+xbyq587IEQLtjO4SMxEhjTK7Q7hQswYZy
	ENcAsiuUK4Y5SlWieZ3aOMM4quSWMgiRUCUmW8XLdActgl4v5qu7S1X2jNGbOtFyjGu2hYg7V33
	NpSBJEdikao5MzFmhd8+Ubg4Em4NsGtp2WVbJEyY/CwVwFopCZE/DURRAjaSCaWCElwbzIJ92VG
	m2wfWCixDVDUDjaHwc0TUoRuXLc+/qO0r533EWGH5UrW4n74d2QipAnE7WhCEu88IXl7hQIMW5e
	lvfdmPPlwhNmmD6prsIhO3yn0je38BzuZJBTRd6KVhc0ao80QixOmw==
X-Received: by 2002:a05:7023:c9d7:20b0:1c5:8625:9f81 with SMTP id a92af1059eb24-1c58625a26emr2191548c88.1.1797843197182;
        Mon, 21 Dec 2026 00:53:17 -0800 (PST)
Received: from raiz ([103.219.206.67])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm26818040c88.11.2026.12.21.00.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:53:16 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au,
	terrelln@fb.com,
	dsterba@suse.com
Cc: davem@davemloft.net,
	wujianyue000@gmail.com,
	suman.kumar.chakraborty@intel.com,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH v2 0/3] crypto: zstd - fix truncation and error handling
Date: Mon, 21 Dec 2026 14:23:02 +0530
Message-ID: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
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

Hi,

This series fixes two bugs in the streaming path of the zstd crypto
driver and releases the acomp walk mappings on the error paths. All
three fixes are for code introduced by the conversion to the acomp API.

Only the streaming path is affected. In-tree users such as zram and
testmgr use the one-shot path, so their behavior doesn't change.

Changes in v2:
- Patch 1, also releases the destination mapping in the error path of
  the zstd_end_stream() loop. (found by sashiko bot)
- Patch 2, clean up the commit messages
- Patch 3 is new and releases the walk mappings on the remaining error
  paths reported by Jianyue Wu.

The -ENOSPC case with an exact sized destination buffer will be
addressed in a separate follow up.

Link to v1: https://lore.kernel.org/all/20261215064546.17004-1-raizudeen.kerneldev@gmail.com/T/

Thanks,
Mohamad Raizudeen

Mohamad Raizudeen (3):
  crypto: zstd - call zstd_end_stream() until it returns zero
  crypto: zstd - Fail on truncated input
  crypto: zstd - release the walk mappings on the error paths

 crypto/zstd.c | 51 +++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 4 deletions(-)

-- 
2.53.0

